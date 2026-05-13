import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:dashboard_pad/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_detail_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/use_cases/get_district_detail_use_case.dart';
import 'package:dashboard_pad/features/dashboard/presentation/bloc/district_detail_bloc.dart';
import 'package:dashboard_pad/features/dashboard/presentation/bloc/district_detail_event_state.dart';

// ── Entry-point ───────────────────────────────────────────────────────────────

class DistrictDetailPage extends StatelessWidget {
  const DistrictDetailPage({super.key, required this.districtId});
  final String districtId; // This is now compositeKey, e.g. "71_010"

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DistrictDetailBloc(
        getDistrictDetail: GetDistrictDetailUseCase(DashboardRepositoryImpl()),
      )..add(DistrictDetailFetchRequested(districtId)),
      child: const _DistrictDetailView(),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _DistrictDetailView extends StatelessWidget {
  const _DistrictDetailView();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0B0F19) : const Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: bg,
      body: BlocBuilder<DistrictDetailBloc, DistrictDetailState>(
        builder: (context, state) {
          return switch (state) {
            DistrictDetailInitial() || DistrictDetailLoading() => Scaffold(
              backgroundColor: bg,
              body: Column(
                children: [
                  _AppBar(isDark: isDark, title: ''),
                  // TODO: Shimmer
                  Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: isDark
                            ? const Color(0xFF00E5FF)
                            : const Color(0xFF1A56DB),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            DistrictDetailFailure(:final message) => Scaffold(
              backgroundColor: bg,
              body: Column(
                children: [
                  _AppBar(isDark: isDark, title: 'Error'),
                  Expanded(
                    child: Center(
                      child: Text(
                        message,
                        style: TextStyle(
                          color: isDark
                              ? const Color(0xFF9CA3AF)
                              : const Color(0xFF4B5563),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            DistrictDetailLoaded(:final detail) => Column(
              children: [
                _AppBar(isDark: isDark, title: detail.name),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _PerformanceCard(isDark: isDark, detail: detail),
                        const SizedBox(height: 20),
                        _StatsGrid(isDark: isDark, detail: detail),
                        const SizedBox(height: 20),
                        _MonthlyTrendCard(isDark: isDark, detail: detail),
                        const SizedBox(height: 20),
                        _PropertyTypesCard(isDark: isDark, detail: detail),
                        const SizedBox(height: 20),
                        _TopAreasCard(isDark: isDark, detail: detail),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          };
        },
      ),
    );
  }
}

// ── AppBar ────────────────────────────────────────────────────────────────────

class _AppBar extends StatelessWidget {
  const _AppBar({required this.isDark, required this.title});
  final bool isDark;
  final String title;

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
          children: [
            GestureDetector(
              onTap: () => context.pop(),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20,
                color: isDark ? Colors.white : const Color(0xFF111827),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : const Color(0xFF111827),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Performance Card ──────────────────────────────────────────────────────────

class _PerformanceCard extends StatelessWidget {
  const _PerformanceCard({required this.isDark, required this.detail});
  final bool isDark;
  final DistrictDetailEntity detail;

  Color get _pctColor {
    if (detail.percentage >= 100) {
      return isDark ? const Color(0xFF34D399) : const Color(0xFF16A34A);
    }
    if (detail.percentage >= 85) {
      return isDark ? const Color(0xFFFB923C) : const Color(0xFFEA580C);
    }
    return isDark ? const Color(0xFFF87171) : const Color(0xFFDC2626);
  }

  @override
  Widget build(BuildContext context) {
    final isUp = detail.trend == 'up';
    final trendBg = isUp
        ? (isDark
              ? const Color(0xFF10B981).withValues(alpha: 0.10)
              : const Color(0xFFF0FDF4))
        : (isDark
              ? const Color(0xFFEF4444).withValues(alpha: 0.10)
              : const Color(0xFFFEF2F2));
    final trendBorder = isUp
        ? (isDark
              ? const Color(0xFF34D399).withValues(alpha: 0.20)
              : const Color(0xFFBBF7D0))
        : (isDark
              ? const Color(0xFFF87171).withValues(alpha: 0.20)
              : const Color(0xFFFECACA));
    final trendIcon = isUp
        ? (isDark ? const Color(0xFF34D399) : const Color(0xFF16A34A))
        : (isDark ? const Color(0xFFF87171) : const Color(0xFFDC2626));

    return _Card(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Capaian Target',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark
                          ? const Color(0xFF9CA3AF)
                          : const Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${detail.percentage}%',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                      color: _pctColor,
                    ),
                  ),
                ],
              ),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: trendBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: trendBorder),
                ),
                child: Icon(
                  isUp
                      ? Icons.trending_up_rounded
                      : Icons.trending_down_rounded,
                  size: 32,
                  color: trendIcon,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            detail.description,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Stats Grid ────────────────────────────────────────────────────────────────

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.isDark, required this.detail});
  final bool isDark;
  final DistrictDetailEntity detail;

  @override
  Widget build(BuildContext context) {
    final items = [
      _StatItem(
        icon: Icons.attach_money_rounded,
        iconColor: isDark ? const Color(0xFF34D399) : const Color(0xFF16A34A),
        label: 'Terkumpul',
        value: detail.collectedFormatted,
      ),
      _StatItem(
        icon: Icons.track_changes_rounded,
        iconColor: isDark ? const Color(0xFF60A5FA) : const Color(0xFF2563EB),
        label: 'Target',
        value: detail.targetFormatted,
      ),
      _StatItem(
        icon: Icons.people_outline_rounded,
        iconColor: isDark ? const Color(0xFFC084FC) : const Color(0xFF9333EA),
        label: 'Wajib Pajak',
        value: detail.taxpayers.toString(),
      ),
      _StatItem(
        icon: Icons.domain_rounded,
        iconColor: isDark ? const Color(0xFFFB923C) : const Color(0xFFEA580C),
        label: 'Properti',
        value: detail.properties.toString(),
      ),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.9,
      children: items
          .map(
            (item) => _Card(
              isDark: isDark,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(item.icon, size: 20, color: item.iconColor),
                      const SizedBox(width: 8),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark
                              ? const Color(0xFF9CA3AF)
                              : const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.value,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : const Color(0xFF111827),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _StatItem {
  const _StatItem({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final Color iconColor;
  final String label, value;
}

// ── Monthly Trend Chart ───────────────────────────────────────────────────────

class _MonthlyTrendCard extends StatelessWidget {
  const _MonthlyTrendCard({required this.isDark, required this.detail});
  final bool isDark;
  final DistrictDetailEntity detail;

  Color get _lineColor =>
      isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB);
  Color get _targetColor =>
      isDark ? const Color(0xFF64748B) : const Color(0xFF9CA3AF);

  @override
  Widget build(BuildContext context) {
    final months = detail.monthlyData.map((e) => e.month).toList();
    final gridColor = isDark
        ? Colors.white.withValues(alpha: 0.05)
        : const Color(0xFFF0F0F0);
    final labelColor = isDark
        ? const Color(0xFF9CA3AF)
        : const Color(0xFF6B7280);
    final maxVal = detail.monthlyData
        .expand((e) => [e.collected, e.target])
        .reduce((a, b) => a > b ? a : b);
    final maxY = (maxVal / 200000000).ceil() * 200000000.0;

    return _Card(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tren Bulanan',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: (months.length - 1).toDouble(),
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
                      reservedSize: 42,
                      interval: maxY / 4,
                      getTitlesWidget: (v, _) => Text(
                        '${(v / 1000000).toStringAsFixed(0)} Jt',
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
                        if (i < 0 || i >= months.length) {
                          return const SizedBox.shrink();
                        }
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
                      final label = s.barIndex == 0 ? 'Terkumpul' : 'Target';
                      final fmt = s.y.toInt().toString().replaceAllMapped(
                        RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
                        (m) => '${m[1]}.',
                      );
                      return LineTooltipItem(
                        '$label\nRp $fmt',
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
                      detail.monthlyData.length,
                      (i) =>
                          FlSpot(i.toDouble(), detail.monthlyData[i].collected),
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
                      detail.monthlyData.length,
                      (i) => FlSpot(i.toDouble(), detail.monthlyData[i].target),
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
            ),
          ),
        ],
      ),
    );
  }
}

// ── Property Types Card ───────────────────────────────────────────────────────

class _PropertyTypesCard extends StatelessWidget {
  const _PropertyTypesCard({required this.isDark, required this.detail});
  final bool isDark;
  final DistrictDetailEntity detail;

  @override
  Widget build(BuildContext context) {
    final accentColor = isDark
        ? const Color(0xFF00E5FF)
        : const Color(0xFF1A56DB);
    final subBg = isDark
        ? Colors.white.withValues(alpha: 0.05)
        : const Color(0xFFF9FAFB);

    return _Card(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Jenis Properti',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 16),
          ...detail.propertyTypes.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: subBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          p.type,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF111827),
                          ),
                        ),
                        Text(
                          p.revenueFormatted,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: accentColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${p.count} properti',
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
            ),
          ),
        ],
      ),
    );
  }
}

// ── Top Areas Card ────────────────────────────────────────────────────────────

class _TopAreasCard extends StatelessWidget {
  const _TopAreasCard({required this.isDark, required this.detail});
  final bool isDark;
  final DistrictDetailEntity detail;

  @override
  Widget build(BuildContext context) {
    final pinBg = isDark
        ? const Color(0xFF00E5FF).withValues(alpha: 0.10)
        : const Color(0xFFEFF6FF);
    final pinBorder = isDark
        ? const Color(0xFF00E5FF).withValues(alpha: 0.20)
        : Colors.transparent;
    final pinColor = isDark ? const Color(0xFF00E5FF) : const Color(0xFF2563EB);

    return _Card(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Area Tertinggi',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 16),
          ...detail.topAreas.asMap().entries.map(
            (entry) => Padding(
              padding: EdgeInsets.only(
                bottom: entry.key < detail.topAreas.length - 1 ? 16 : 0,
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: pinBg,
                      shape: BoxShape.circle,
                      border: Border.all(color: pinBorder),
                    ),
                    child: Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: pinColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.value.area,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF111827),
                          ),
                        ),
                        Text(
                          '${entry.value.percentage}% dari total',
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
                    entry.value.collectedFormatted,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : const Color(0xFF111827),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Shared Card Widget ────────────────────────────────────────────────────────

class _Card extends StatelessWidget {
  const _Card({required this.isDark, required this.child, this.padding});
  final bool isDark;
  final Widget child;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(20),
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
      child: child,
    );
  }
}
