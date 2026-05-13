import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:dashboard_pad/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/use_cases/get_dashboard_use_cases.dart';
import 'package:dashboard_pad/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:dashboard_pad/features/dashboard/presentation/bloc/dashboard_event_state.dart';

// ── Entry-point ───────────────────────────────────────────────────────────────

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = DashboardRepositoryImpl();
    return BlocProvider(
      create: (_) => DashboardBloc(
        getSummary: GetDashboardSummaryUseCase(repo),
        getChart: GetDashboardChartUseCase(repo),
        getDistricts: GetDistrictPerformanceUseCase(repo),
      )..add(const DashboardFetchRequested()),
      child: const _DashboardView(),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        _AppBar(isDark: isDark),
        Expanded(
          child: RefreshIndicator(
            color: isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB),
            onRefresh: () async {
              context.read<DashboardBloc>().add(
                const DashboardRefreshRequested(),
              );
              // Tunggu sampai semua selesai
              await context.read<DashboardBloc>().stream.firstWhere(
                (s) =>
                    s.summaryStatus != FetchStatus.loading &&
                    s.chartStatus != FetchStatus.loading &&
                    s.districtStatus != FetchStatus.loading,
              );
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SummarySection(isDark: isDark),
                  const SizedBox(height: 20),
                  _ComplianceSection(isDark: isDark),
                  const SizedBox(height: 20),
                  _ChartSection(isDark: isDark),
                  const SizedBox(height: 20),
                  _DistrictSection(isDark: isDark),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── App Bar ───────────────────────────────────────────────────────────────────

class _AppBar extends StatelessWidget {
  const _AppBar({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
          border: isDark
              ? Border(
                  bottom: BorderSide(
                    color: Colors.white.withValues(alpha: 0.10),
                  ),
                )
              : null,
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                  ),
                ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Pendapatan Daerah',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : const Color(0xFF111827),
              ),
            ),
            GestureDetector(
              onTap: () => context.push('/notifications'),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    Icons.notifications_outlined,
                    size: 26,
                    color: isDark ? Colors.white : const Color(0xFF374151),
                  ),
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF00E5FF) : Colors.red,
                        shape: BoxShape.circle,
                        boxShadow: isDark
                            ? [
                                BoxShadow(
                                  color: const Color(
                                    0xFF00E5FF,
                                  ).withValues(alpha: 0.8),
                                  blurRadius: 6,
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shimmer helper ────────────────────────────────────────────────────────────

class _ShimmerBox extends StatelessWidget {
  const _ShimmerBox({
    required this.width,
    required this.height,
    this.radius = 12,
  });
  final double width, height, radius;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark ? const Color(0xFF2A2A3A) : const Color(0xFFE0E0E0),
      highlightColor: isDark
          ? const Color(0xFF3A3A4A)
          : const Color(0xFFF5F5F5),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

// ── Summary Section ───────────────────────────────────────────────────────────

class _SummarySection extends StatelessWidget {
  const _SummarySection({required this.isDark});
  final bool isDark;

  String _formatRupiah(double val) {
    if (val >= 1000000000) {
      return 'Rp ${(val / 1000000000).toStringAsFixed(2)}M';
    }
    if (val >= 1000000) return 'Rp ${(val / 1000000).toStringAsFixed(1)}Jt';
    return 'Rp ${val.toStringAsFixed(0)}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      buildWhen: (p, c) =>
          p.summaryStatus != c.summaryStatus || p.summary != c.summary,
      builder: (context, state) {
        if (state.summaryStatus == FetchStatus.loading ||
            state.summaryStatus == FetchStatus.initial) {
          return Row(
            children: [
              Expanded(
                child: _ShimmerBox(
                  width: double.infinity,
                  height: 68,
                  radius: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ShimmerBox(
                  width: double.infinity,
                  height: 68,
                  radius: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ShimmerBox(
                  width: double.infinity,
                  height: 68,
                  radius: 20,
                ),
              ),
            ],
          );
        }

        if (state.summaryStatus == FetchStatus.failure) {
          return _ErrorChip(
            isDark: isDark,
            message: state.summaryError ?? 'Gagal memuat data',
          );
        }

        final s = state.summary!;
        return Row(
          children: [
            Expanded(
              child: _SummaryCard(
                isDark: isDark,
                label: 'Total Pendapatan',
                value: _formatRupiah(s.totalPendapatan),
                valueColor: isDark ? Colors.white : const Color(0xFF111827),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SummaryCard(
                isDark: isDark,
                label: 'Capaian',
                value: '${s.capaianPersen.toStringAsFixed(1)}%',
                valueColor: isDark
                    ? const Color(0xFF00E5FF)
                    : const Color(0xFF1A56DB),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SummaryCard(
                isDark: isDark,
                label: 'Belum Bayar',
                value: '${s.wpBelumBayar}',
                valueColor: isDark ? Colors.white : const Color(0xFF111827),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.isDark,
    required this.label,
    required this.value,
    required this.valueColor,
  });
  final bool isDark;
  final String label, value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final labelColor = isDark
        ? const Color(0xFF9CA3AF)
        : const Color(0xFF6B7280);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark
            ? Border.all(color: Colors.white.withValues(alpha: 0.10))
            : null,
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 6,
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 10, color: labelColor, height: 1.3),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Compliance Section ────────────────────────────────────────────────────────

class _ComplianceSection extends StatelessWidget {
  const _ComplianceSection({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      buildWhen: (p, c) =>
          p.summaryStatus != c.summaryStatus || p.summary != c.summary,
      builder: (context, state) {
        if (state.summaryStatus == FetchStatus.loading ||
            state.summaryStatus == FetchStatus.initial) {
          return _ShimmerBox(width: double.infinity, height: 46, radius: 20);
        }

        final pct = state.summary?.capaianPersen ?? 0;
        final isGood = pct >= 85;
        final label = pct >= 100
            ? 'Kepatuhan: Sangat Baik'
            : pct >= 85
            ? 'Kepatuhan: Baik'
            : 'Kepatuhan: Perlu Perhatian';
        final dotColor = isGood
            ? (isDark ? const Color(0xFF34D399) : const Color(0xFF4ADE80))
            : const Color(0xFFF97316);
        final textColor = isGood
            ? (isDark ? const Color(0xFF6EE7B7) : const Color(0xFF15803D))
            : (isDark ? const Color(0xFFFB923C) : const Color(0xFFC2410C));
        final bg = isGood
            ? (isDark
                  ? const Color(0xFF10B981).withValues(alpha: 0.10)
                  : const Color(0xFFF0FDF4))
            : (isDark
                  ? const Color(0xFFF97316).withValues(alpha: 0.10)
                  : const Color(0xFFFFF7ED));

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: isDark
                ? Border.all(color: Colors.white.withValues(alpha: 0.10))
                : null,
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                    ),
                  ],
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(label, style: TextStyle(fontSize: 14, color: textColor)),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Chart Section ─────────────────────────────────────────────────────────────

class _ChartSection extends StatelessWidget {
  const _ChartSection({required this.isDark});
  final bool isDark;

  Color get _lineColor =>
      isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB);
  Color get _targetColor =>
      isDark ? const Color(0xFF64748B) : const Color(0xFF9CA3AF);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      buildWhen: (p, c) =>
          p.chartStatus != c.chartStatus || p.chartData != c.chartData,
      builder: (context, state) {
        Widget content;

        if (state.chartStatus == FetchStatus.loading ||
            state.chartStatus == FetchStatus.initial) {
          content = _ShimmerBox(
            width: double.infinity,
            height: 200,
            radius: 12,
          );
        } else if (state.chartStatus == FetchStatus.failure) {
          content = _ErrorChip(
            isDark: isDark,
            message: state.chartError ?? 'Gagal memuat grafik',
          );
        } else {
          content = SizedBox(height: 200, child: _buildChart(state.chartData));
        }

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: isDark
                ? Border.all(color: Colors.white.withValues(alpha: 0.10))
                : null,
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pendapatan vs Target',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 16),
              content,
              if (state.chartStatus == FetchStatus.success) ...[
                const SizedBox(height: 12),
                _buildLegend(),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildChart(List<MonthlyRevenueEntity> data) {
    if (data.isEmpty) {
      return const Center(child: Text('Tidak ada data grafik'));
    }
    final months = data.map((e) => e.month).toList();
    final gridColor = isDark
        ? Colors.white.withValues(alpha: 0.05)
        : const Color(0xFFF0F0F0);
    final labelColor = isDark
        ? const Color(0xFF9CA3AF)
        : const Color(0xFF6B7280);
    final maxY =
        data
            .expand((e) => [e.revenue, e.target])
            .fold(0.0, (a, b) => a > b ? a : b) *
        1.2;

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: (data.length - 1).toDouble(),
        minY: 0,
        maxY: maxY,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: maxY / 4,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: gridColor, strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 48,
              interval: maxY / 4,
              getTitlesWidget: (v, _) => Text(
                v >= 1000000000
                    ? '${(v / 1000000000).toStringAsFixed(1)}M'
                    : '${(v / 1000000).toStringAsFixed(0)}Jt',
                style: TextStyle(fontSize: 10, color: labelColor),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              getTitlesWidget: (v, _) {
                final i = v.toInt();
                if (i < 0 || i >= months.length) return const SizedBox.shrink();
                return Text(
                  months[i],
                  style: TextStyle(fontSize: 11, color: labelColor),
                );
              },
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) =>
                isDark ? const Color(0xFF0F172A) : Colors.white,
            tooltipRoundedRadius: 12,
            getTooltipItems: (spots) => spots.map((s) {
              final color = s.barIndex == 0 ? _lineColor : _targetColor;
              final label = s.barIndex == 0 ? 'Pendapatan' : 'Target';
              final formatted = s.y >= 1000000000
                  ? 'Rp ${(s.y / 1000000000).toStringAsFixed(2)}M'
                  : 'Rp ${(s.y / 1000000).toStringAsFixed(0)}Jt';
              return LineTooltipItem(
                '$label\n$formatted',
                TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              );
            }).toList(),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: List.generate(
              data.length,
              (i) => FlSpot(i.toDouble(), data[i].revenue),
            ),
            isCurved: true,
            color: _lineColor,
            barWidth: 2,
            dotData: FlDotData(
              getDotPainter: (s, p, b, i) =>
                  FlDotCirclePainter(radius: 4, color: _lineColor),
            ),
          ),
          LineChartBarData(
            spots: List.generate(
              data.length,
              (i) => FlSpot(i.toDouble(), data[i].target),
            ),
            isCurved: true,
            color: _targetColor,
            barWidth: 2,
            dashArray: [5, 5],
            dotData: FlDotData(
              getDotPainter: (s, p, b, i) =>
                  FlDotCirclePainter(radius: 4, color: _targetColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _LegendDot(color: _lineColor, label: 'Pendapatan', dashed: false),
        const SizedBox(width: 16),
        _LegendDot(color: _targetColor, label: 'Target', dashed: true),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.color,
    required this.label,
    required this.dashed,
  });
  final Color color;
  final String label;
  final bool dashed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomPaint(
          size: const Size(24, 2),
          painter: _LinePainter(color: color, dashed: dashed),
        ),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(fontSize: 12, color: color)),
      ],
    );
  }
}

class _LinePainter extends CustomPainter {
  const _LinePainter({required this.color, required this.dashed});
  final Color color;
  final bool dashed;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    if (!dashed) {
      canvas.drawLine(
        Offset(0, size.height / 2),
        Offset(size.width, size.height / 2),
        paint,
      );
    } else {
      double x = 0;
      while (x < size.width) {
        canvas.drawLine(
          Offset(x, size.height / 2),
          Offset((x + 5).clamp(0, size.width), size.height / 2),
          paint,
        );
        x += 10;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── District Section ──────────────────────────────────────────────────────────

class _DistrictSection extends StatelessWidget {
  const _DistrictSection({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      buildWhen: (p, c) =>
          p.districtStatus != c.districtStatus || p.districts != c.districts,
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: isDark
                ? Border.all(color: Colors.white.withValues(alpha: 0.10))
                : null,
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Kinerja Per Kecamatan',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : const Color(0xFF111827),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.push('/districts'),
                    child: Text(
                      'Lihat Semua',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isDark
                            ? const Color(0xFF00E5FF)
                            : const Color(0xFF1A56DB),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (state.districtStatus == FetchStatus.loading ||
                  state.districtStatus == FetchStatus.initial)
                Column(
                  children: List.generate(
                    4,
                    (i) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _ShimmerBox(
                        width: double.infinity,
                        height: 56,
                        radius: 12,
                      ),
                    ),
                  ),
                )
              else if (state.districtStatus == FetchStatus.failure)
                _ErrorChip(
                  isDark: isDark,
                  message: state.districtError ?? 'Gagal memuat kecamatan',
                )
              else
                _DistrictList(isDark: isDark, districts: state.districts),
            ],
          ),
        );
      },
    );
  }
}

class _DistrictList extends StatelessWidget {
  const _DistrictList({required this.isDark, required this.districts});
  final bool isDark;
  final List<DistrictPerformanceEntity> districts;

  @override
  Widget build(BuildContext context) {
    // Tampilkan top 4
    final items = districts.take(4).toList();
    return Column(
      children: items
          .map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _DistrictItem(isDark: isDark, district: d),
            ),
          )
          .toList(),
    );
  }
}

class _DistrictItem extends StatelessWidget {
  const _DistrictItem({required this.isDark, required this.district});
  final bool isDark;
  final DistrictPerformanceEntity district;

  Color get _accent {
    switch (district.status) {
      case DistrictStatus.excellent:
      case DistrictStatus.good:
        return isDark ? const Color(0xFF34D399) : const Color(0xFF22C55E);
      case DistrictStatus.warning:
        return isDark ? const Color(0xFFFB923C) : const Color(0xFFF97316);
      case DistrictStatus.poor:
        return isDark ? const Color(0xFFF87171) : const Color(0xFFEF4444);
    }
  }

  Color get _bg {
    switch (district.status) {
      case DistrictStatus.excellent:
      case DistrictStatus.good:
        return isDark
            ? const Color(0xFF10B981).withValues(alpha: 0.10)
            : const Color(0xFFF0FDF4);
      case DistrictStatus.warning:
        return isDark
            ? const Color(0xFFF97316).withValues(alpha: 0.10)
            : const Color(0xFFFFF7ED);
      case DistrictStatus.poor:
        return isDark
            ? const Color(0xFFEF4444).withValues(alpha: 0.10)
            : const Color(0xFFFEF2F2);
    }
  }

  String get _subtitle {
    switch (district.status) {
      case DistrictStatus.excellent:
        return 'Melampaui target';
      case DistrictStatus.good:
        return 'Di atas target';
      case DistrictStatus.warning:
        return 'Mendekati target';
      case DistrictStatus.poor:
        return 'Tertinggal';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: _accent, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  district.name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : const Color(0xFF111827),
                  ),
                ),
                Text(
                  _subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark
                        ? const Color(0xFF9CA3AF)
                        : const Color(0xFF4B5563),
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${district.percentage}%',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: _accent,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Error chip ────────────────────────────────────────────────────────────────

class _ErrorChip extends StatelessWidget {
  const _ErrorChip({required this.isDark, required this.message});
  final bool isDark;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFFEF4444).withValues(alpha: 0.10)
            : const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 16,
            color: Color(0xFFEF4444),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(fontSize: 12, color: Color(0xFFEF4444)),
            ),
          ),
        ],
      ),
    );
  }
}
