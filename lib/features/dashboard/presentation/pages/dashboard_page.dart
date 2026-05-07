import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';

// ── Static data ───────────────────────────────────────────────────────────────

const _monthlyData = [
  MonthlyRevenueEntity(month: 'Jan', revenue: 850000, target: 900000),
  MonthlyRevenueEntity(month: 'Feb', revenue: 920000, target: 950000),
  MonthlyRevenueEntity(month: 'Mar', revenue: 1050000, target: 1000000),
  MonthlyRevenueEntity(month: 'Apr', revenue: 980000, target: 1050000),
  MonthlyRevenueEntity(month: 'May', revenue: 1100000, target: 1100000),
  MonthlyRevenueEntity(month: 'Jun', revenue: 1150000, target: 1150000),
];

const _districts = [
  DistrictPerformanceEntity(name: 'Menteng', percentage: 112, status: DistrictStatus.excellent),
  DistrictPerformanceEntity(name: 'T. Abang', percentage: 105, status: DistrictStatus.excellent),
  DistrictPerformanceEntity(name: 'Gambir', percentage: 101, status: DistrictStatus.good),
  DistrictPerformanceEntity(name: 'S. Besar', percentage: 99, status: DistrictStatus.good),
  DistrictPerformanceEntity(name: 'Kemayoran', percentage: 96, status: DistrictStatus.warning),
  DistrictPerformanceEntity(name: 'Senen', percentage: 92, status: DistrictStatus.warning),
  DistrictPerformanceEntity(name: 'C. Putih', percentage: 87, status: DistrictStatus.poor),
  DistrictPerformanceEntity(name: 'J. Baru', percentage: 82, status: DistrictStatus.poor),
];

// ── Page ──────────────────────────────────────────────────────────────────────

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        _AppBar(isDark: isDark),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SummaryCards(isDark: isDark),
                const SizedBox(height: 20),
                _ComplianceChip(isDark: isDark),
                const SizedBox(height: 20),
                _RevenueChartCard(isDark: isDark),
                const SizedBox(height: 20),
                _DistrictCard(isDark: isDark),
              ],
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
              ? Border(bottom: BorderSide(color: Colors.white.withValues(alpha: 0.10)))
              : null,
          boxShadow: isDark
              ? null
              : [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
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
                  Icon(Icons.notifications_outlined, size: 26,
                      color: isDark ? Colors.white : const Color(0xFF374151)),
                  Positioned(
                    top: -2, right: -2,
                    child: Container(
                      width: 10, height: 10,
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF00E5FF) : Colors.red,
                        shape: BoxShape.circle,
                        boxShadow: isDark
                            ? [BoxShadow(color: const Color(0xFF00E5FF).withValues(alpha: 0.8), blurRadius: 6)]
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

// ── Summary Cards ─────────────────────────────────────────────────────────────

class _SummaryCards extends StatelessWidget {
  const _SummaryCards({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final labelColor = isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);
    final valueColor = isDark ? Colors.white : const Color(0xFF111827);
    final blueColor = isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB);

    return Row(
      children: [
        Expanded(child: _SummaryCard(isDark: isDark, label: 'Total Pendapatan',
            value: 'Rp 6,05M', valueColor: valueColor, labelColor: labelColor)),
        const SizedBox(width: 12),
        Expanded(child: _SummaryCard(isDark: isDark, label: 'Capaian',
            value: '98.5%', valueColor: blueColor, labelColor: labelColor)),
        const SizedBox(width: 12),
        Expanded(child: _SummaryCard(isDark: isDark, label: 'Belum Bayar',
            value: '342', valueColor: valueColor, labelColor: labelColor)),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.isDark, required this.label,
    required this.value, required this.valueColor, required this.labelColor,
  });
  final bool isDark;
  final String label, value;
  final Color valueColor, labelColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.10)) : null,
        boxShadow: isDark ? null : [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 10, color: labelColor, height: 1.3)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: valueColor)),
        ],
      ),
    );
  }
}

// ── Compliance Chip ───────────────────────────────────────────────────────────

class _ComplianceChip extends StatelessWidget {
  const _ComplianceChip({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.10)) : null,
        boxShadow: isDark ? null : [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 6)],
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF10B981).withValues(alpha: 0.10) : const Color(0xFFF0FDF4),
          borderRadius: BorderRadius.circular(999),
          border: isDark ? Border.all(color: const Color(0xFF34D399).withValues(alpha: 0.20)) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8, height: 8,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF34D399) : const Color(0xFF4ADE80),
                shape: BoxShape.circle,
                boxShadow: isDark
                    ? [BoxShadow(color: const Color(0xFF34D399).withValues(alpha: 0.6), blurRadius: 6)]
                    : null,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Kepatuhan: Baik',
              style: TextStyle(
                fontSize: 14,
                color: isDark ? const Color(0xFF6EE7B7) : const Color(0xFF15803D),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Revenue Chart Card ────────────────────────────────────────────────────────

class _RevenueChartCard extends StatelessWidget {
  const _RevenueChartCard({required this.isDark});
  final bool isDark;

  Color get _lineColor => isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB);
  Color get _targetColor => isDark ? const Color(0xFF64748B) : const Color(0xFF9CA3AF);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.10)) : null,
        boxShadow: isDark ? null : [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pendapatan vs Target',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF111827))),
          const SizedBox(height: 16),
          SizedBox(height: 200, child: _buildChart()),
          const SizedBox(height: 12),
          _buildLegend(),
        ],
      ),
    );
  }

  Widget _buildChart() {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
    final gridColor = isDark ? Colors.white.withValues(alpha: 0.05) : const Color(0xFFF0F0F0);
    final labelColor = isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);

    return LineChart(
      LineChartData(
        minX: 0, maxX: 5, minY: 0, maxY: 1200000,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 300000,
          getDrawingHorizontalLine: (_) => FlLine(color: gridColor, strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: 300000,
              getTitlesWidget: (v, _) => Text(
                '${(v / 1000000).toStringAsFixed(1)}M',
                style: TextStyle(fontSize: 11, color: labelColor),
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
                return Text(months[i], style: TextStyle(fontSize: 11, color: labelColor));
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
              final formatted = s.y.toInt().toString()
                  .replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.');
              return LineTooltipItem(
                '$label\nRp $formatted',
                TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600),
              );
            }).toList(),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: List.generate(_monthlyData.length,
                (i) => FlSpot(i.toDouble(), _monthlyData[i].revenue)),
            isCurved: true,
            color: _lineColor,
            barWidth: 2,
            dotData: FlDotData(
              getDotPainter: (spot, pct, bar, idx) =>
                  FlDotCirclePainter(radius: 4, color: _lineColor),
            ),
          ),
          LineChartBarData(
            spots: List.generate(_monthlyData.length,
                (i) => FlSpot(i.toDouble(), _monthlyData[i].target)),
            isCurved: true,
            color: _targetColor,
            barWidth: 2,
            dashArray: [5, 5],
            dotData: FlDotData(
              getDotPainter: (spot, pct, bar, idx) =>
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
  const _LegendDot({required this.color, required this.label, required this.dashed});
  final Color color;
  final String label;
  final bool dashed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomPaint(size: const Size(24, 2), painter: _LinePainter(color: color, dashed: dashed)),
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
    final paint = Paint()..color = color..strokeWidth = 2..style = PaintingStyle.stroke;
    if (!dashed) {
      canvas.drawLine(Offset(0, size.height / 2), Offset(size.width, size.height / 2), paint);
    } else {
      double x = 0;
      while (x < size.width) {
        canvas.drawLine(Offset(x, size.height / 2), Offset((x + 5).clamp(0, size.width), size.height / 2), paint);
        x += 10;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── District Performance Card ─────────────────────────────────────────────────

class _DistrictCard extends StatelessWidget {
  const _DistrictCard({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.10)) : null,
        boxShadow: isDark ? null : [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Kinerja Per Kecamatan',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : const Color(0xFF111827))),
              GestureDetector(
                onTap: () => context.push('/districts'),
                child: Text('Lihat Semua',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500,
                        color: isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB))),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _DistrictMapGrid(isDark: isDark),
          const SizedBox(height: 16),
          _DistrictList(isDark: isDark),
        ],
      ),
    );
  }
}

class _DistrictMapGrid extends StatelessWidget {
  const _DistrictMapGrid({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1E3A5F).withValues(alpha: 0.3), const Color(0xFF2D1B69).withValues(alpha: 0.3)]
              : [const Color(0xFFEFF6FF), const Color(0xFFF5F3FF)],
        ),
        border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.10)) : null,
      ),
      child: Column(
        children: [
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 6,
            mainAxisSpacing: 6,
            childAspectRatio: 1.1,
            children: _districts.map((d) => _DistrictTile(d: d, isDark: isDark)).toList(),
          ),
          const SizedBox(height: 12),
          Divider(color: Colors.white.withValues(alpha: 0.10), height: 1),
          const SizedBox(height: 10),
          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _MapLegend(color: isDark ? const Color(0xFF10B981) : const Color(0xFF22C55E), label: '>100%', isDark: isDark),
              const SizedBox(width: 8),
              _MapLegend(color: const Color(0xFF3B82F6), label: '95-100%', isDark: isDark),
              const SizedBox(width: 8),
              _MapLegend(color: const Color(0xFFF97316), label: '85-95%', isDark: isDark),
              const SizedBox(width: 8),
              _MapLegend(color: const Color(0xFFEF4444), label: '<85%', isDark: isDark),
            ],
          ),
        ],
      ),
    );
  }
}

class _DistrictTile extends StatelessWidget {
  const _DistrictTile({required this.d, required this.isDark});
  final DistrictPerformanceEntity d;
  final bool isDark;

  Color get _bg {
    switch (d.status) {
      case DistrictStatus.excellent: return isDark ? const Color(0xFF10B981).withValues(alpha: 0.20) : const Color(0xFFDCFCE7);
      case DistrictStatus.good:      return isDark ? const Color(0xFF3B82F6).withValues(alpha: 0.20) : const Color(0xFFDBEAFE);
      case DistrictStatus.warning:   return isDark ? const Color(0xFFF97316).withValues(alpha: 0.20) : const Color(0xFFFED7AA);
      case DistrictStatus.poor:      return isDark ? const Color(0xFFEF4444).withValues(alpha: 0.20) : const Color(0xFFFEE2E2);
    }
  }

  Color get _border {
    switch (d.status) {
      case DistrictStatus.excellent: return isDark ? const Color(0xFF34D399).withValues(alpha: 0.30) : const Color(0xFF86EFAC);
      case DistrictStatus.good:      return isDark ? const Color(0xFF60A5FA).withValues(alpha: 0.30) : const Color(0xFF93C5FD);
      case DistrictStatus.warning:   return isDark ? const Color(0xFFFB923C).withValues(alpha: 0.30) : const Color(0xFFFDBA74);
      case DistrictStatus.poor:      return isDark ? const Color(0xFFF87171).withValues(alpha: 0.30) : const Color(0xFFFCA5A5);
    }
  }

  Color get _textColor {
    switch (d.status) {
      case DistrictStatus.excellent: return isDark ? const Color(0xFF34D399) : const Color(0xFF15803D);
      case DistrictStatus.good:      return isDark ? const Color(0xFF60A5FA) : const Color(0xFF1D4ED8);
      case DistrictStatus.warning:   return isDark ? const Color(0xFFFB923C) : const Color(0xFFC2410C);
      case DistrictStatus.poor:      return isDark ? const Color(0xFFF87171) : const Color(0xFFB91C1C);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: _bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(d.name,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF111827), height: 1.2)),
          const SizedBox(height: 2),
          Text('${d.percentage}%',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _textColor)),
        ],
      ),
    );
  }
}

class _MapLegend extends StatelessWidget {
  const _MapLegend({required this.color, required this.label, required this.isDark});
  final Color color;
  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 10, height: 10,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 3),
        Text(label, style: TextStyle(fontSize: 10,
            color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563))),
      ],
    );
  }
}

class _DistrictList extends StatelessWidget {
  const _DistrictList({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final topItems = [
      _DistrictListItem(name: 'Kec. Menteng', subtitle: 'Di atas target',
          percentage: '112%', status: DistrictStatus.excellent, isDark: isDark),
      _DistrictListItem(name: 'Kec. Tanah Abang', subtitle: 'Di atas target',
          percentage: '105%', status: DistrictStatus.excellent, isDark: isDark),
      _DistrictListItem(name: 'Kec. Cempaka Putih', subtitle: 'Tertinggal',
          percentage: '87%', status: DistrictStatus.poor, isDark: isDark),
      _DistrictListItem(name: 'Kec. Johar Baru', subtitle: 'Tertinggal',
          percentage: '82%', status: DistrictStatus.poor, isDark: isDark),
    ];
    return Column(
      children: topItems
          .map((item) => Padding(padding: const EdgeInsets.only(bottom: 12), child: item))
          .toList(),
    );
  }
}

class _DistrictListItem extends StatelessWidget {
  const _DistrictListItem({
    required this.name, required this.subtitle,
    required this.percentage, required this.status, required this.isDark,
  });
  final String name, subtitle, percentage;
  final DistrictStatus status;
  final bool isDark;

  Color get _accent {
    if (status == DistrictStatus.excellent || status == DistrictStatus.good) {
      return isDark ? const Color(0xFF34D399) : const Color(0xFF22C55E);
    }
    return isDark ? const Color(0xFFF87171) : const Color(0xFFEF4444);
  }

  Color get _bg {
    if (status == DistrictStatus.excellent || status == DistrictStatus.good) {
      return isDark ? const Color(0xFF10B981).withValues(alpha: 0.10) : const Color(0xFFF0FDF4);
    }
    return isDark ? const Color(0xFFEF4444).withValues(alpha: 0.10) : const Color(0xFFFEF2F2);
  }

  Color get _border {
    if (status == DistrictStatus.excellent || status == DistrictStatus.good) {
      return isDark ? const Color(0xFF34D399).withValues(alpha: 0.20) : Colors.transparent;
    }
    return isDark ? const Color(0xFFF87171).withValues(alpha: 0.20) : Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Row(
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: _accent, shape: BoxShape.circle)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : const Color(0xFF111827))),
                Text(subtitle, style: TextStyle(fontSize: 12,
                    color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563))),
              ],
            ),
          ),
          Text(percentage, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _accent)),
        ],
      ),
    );
  }
}
