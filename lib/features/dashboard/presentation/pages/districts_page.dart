// ignore_for_file: curly_braces_in_flow_control_structures

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:dashboard_pad/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/use_cases/get_districts_from_api_use_case.dart';
import 'package:dashboard_pad/features/dashboard/presentation/bloc/districts_bloc.dart';
import 'package:dashboard_pad/features/dashboard/presentation/bloc/districts_event_state.dart';

// ── Entry-point ───────────────────────────────────────────────────────────────

class DistrictsPage extends StatelessWidget {
  const DistrictsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = DashboardRepositoryImpl();
    return BlocProvider(
      create: (_) =>
          DistrictsBloc(getDistrictsUseCase: GetDistrictsFromApiUseCase(repo))
            ..add(const DistrictsFetchRequested()),
      child: const _DistrictsView(),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _DistrictsView extends StatefulWidget {
  const _DistrictsView();

  @override
  State<_DistrictsView> createState() => _DistrictsViewState();
}

class _DistrictsViewState extends State<_DistrictsView> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0B0F19)
          : const Color(0xFFF8F9FA),
      body: Column(
        children: [
          _AppBar(isDark: isDark),
          Expanded(
            child: BlocBuilder<DistrictsBloc, DistrictsState>(
              builder: (context, state) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ── SHIMMER: Summary Stats ──────────────────────────────
                      // Bungkus _SummaryStats dengan kondisi di bawah:
                      // Jika state.isLoading → tampilkan shimmer row berisi 3 kotak.
                      // Jika state.status == success → tampilkan _SummaryStats.
                      if (state.isLoading)
                        _ShimmerRow(isDark: isDark)
                      else if (state.status == FetchStatus.failure)
                        _ErrorBanner(
                          isDark: isDark,
                          message: state.error ?? 'Gagal memuat data',
                        )
                      else
                        _SummaryStats(
                          isDark: isDark,
                          totalKecamatan: state.totalKecamatan,
                          aboveTargetCount: state.aboveTargetCount,
                          belowTargetCount: state.belowTargetCount,
                        ),

                      const SizedBox(height: 20),
                      _SearchFilterRow(
                        isDark: isDark,
                        searchCtrl: _searchCtrl,
                        selectedFilter: state.selectedFilter,
                        onSearch: (q) => context.read<DistrictsBloc>().add(
                          DistrictsSearchChanged(q),
                        ),
                        onFilterTap: () =>
                            _showFilterDialog(context, state, isDark),
                      ),
                      const SizedBox(height: 20),

                      // ── SHIMMER: District Cards ─────────────────────────────
                      // Jika loading → tampilkan 4 buah shimmer card.
                      // Jika loaded → tampilkan _DistrictsList normal.
                      if (state.isLoading)
                        _ShimmerCards(isDark: isDark)
                      else
                        _DistrictsList(
                          isDark: isDark,
                          districts: state.filtered,
                          searchQuery: state.searchQuery,
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext ctx, DistrictsState state, bool isDark) {
    showDialog<void>(
      context: ctx,
      barrierColor: Colors.black54,
      builder: (_) => BlocProvider.value(
        value: ctx.read<DistrictsBloc>(),
        child: _FilterDialog(
          isDark: isDark,
          selectedFilter: state.selectedFilter,
        ),
      ),
    );
  }
}

// ── AppBar ────────────────────────────────────────────────────────────────────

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
              'Kinerja Kecamatan',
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

// ── Summary Stats ─────────────────────────────────────────────────────────────

class _SummaryStats extends StatelessWidget {
  const _SummaryStats({
    required this.isDark,
    required this.totalKecamatan,
    required this.aboveTargetCount,
    required this.belowTargetCount,
  });
  final bool isDark;
  final int totalKecamatan;
  final int aboveTargetCount;
  final int belowTargetCount;

  @override
  Widget build(BuildContext context) {
    final labelColor = isDark
        ? const Color(0xFF9CA3AF)
        : const Color(0xFF6B7280);

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            isDark: isDark,
            label: 'Total Kecamatan',
            value: '$totalKecamatan',
            valueColor: isDark ? Colors.white : const Color(0xFF111827),
            labelColor: labelColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            isDark: isDark,
            label: 'Di Atas Target',
            value: '$aboveTargetCount',
            valueColor: isDark
                ? const Color(0xFF34D399)
                : const Color(0xFF16A34A),
            labelColor: labelColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            isDark: isDark,
            label: 'Tertinggal',
            value: '$belowTargetCount',
            valueColor: isDark
                ? const Color(0xFFF87171)
                : const Color(0xFFDC2626),
            labelColor: labelColor,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.isDark,
    required this.label,
    required this.value,
    required this.valueColor,
    required this.labelColor,
  });
  final bool isDark;
  final String label, value;
  final Color valueColor, labelColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
          Text(label, style: TextStyle(fontSize: 12, color: labelColor)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Search & Filter ───────────────────────────────────────────────────────────

class _SearchFilterRow extends StatelessWidget {
  const _SearchFilterRow({
    required this.isDark,
    required this.searchCtrl,
    required this.selectedFilter,
    required this.onSearch,
    required this.onFilterTap,
  });
  final bool isDark;
  final TextEditingController searchCtrl;
  final String selectedFilter;
  final ValueChanged<String> onSearch;
  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    final iconColor = isDark
        ? const Color(0xFF6B7280)
        : const Color(0xFF9CA3AF);
    final hasFilter = selectedFilter != 'all';

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.05)
                  : Colors.white,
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
            child: Row(
              children: [
                Icon(Icons.search_rounded, size: 20, color: iconColor),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: searchCtrl,
                    onChanged: onSearch,
                    style: TextStyle(
                      fontSize: 14,
                      color: isDark ? Colors.white : const Color(0xFF111827),
                    ),
                    decoration: InputDecoration(
                      hintText: 'Cari kecamatan...',
                      hintStyle: TextStyle(fontSize: 14, color: iconColor),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: onFilterTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: hasFilter
                  ? (isDark
                        ? const Color(0xFF00E5FF).withValues(alpha: 0.15)
                        : const Color(0xFF1A56DB).withValues(alpha: 0.10))
                  : (isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.white),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: hasFilter
                    ? (isDark
                          ? const Color(0xFF00E5FF).withValues(alpha: 0.40)
                          : const Color(0xFF1A56DB).withValues(alpha: 0.30))
                    : (isDark
                          ? Colors.white.withValues(alpha: 0.10)
                          : Colors.transparent),
              ),
              boxShadow: isDark || hasFilter
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 6,
                      ),
                    ],
            ),
            child: Icon(
              Icons.tune_rounded,
              size: 20,
              color: hasFilter
                  ? (isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB))
                  : (isDark
                        ? const Color(0xFF9CA3AF)
                        : const Color(0xFF4B5563)),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Districts List ────────────────────────────────────────────────────────────

class _DistrictsList extends StatelessWidget {
  const _DistrictsList({
    required this.isDark,
    required this.districts,
    required this.searchQuery,
  });
  final bool isDark;
  final List<DistrictEntity> districts;
  final String searchQuery;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            searchQuery.isNotEmpty
                ? 'Daftar Kecamatan (${districts.length} hasil)'
                : 'Daftar Kecamatan',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? const Color(0xFFD1D5DB) : const Color(0xFF374151),
            ),
          ),
        ),
        if (districts.isEmpty)
          _EmptyState(isDark: isDark)
        else
          ...districts.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _DistrictCard(district: d, isDark: isDark),
            ),
          ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark
            ? Border.all(color: Colors.white.withValues(alpha: 0.10))
            : null,
      ),
      child: Center(
        child: Text(
          'Tidak ada kecamatan ditemukan',
          style: TextStyle(
            fontSize: 14,
            color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563),
          ),
        ),
      ),
    );
  }
}

// ── District Card ─────────────────────────────────────────────────────────────

class _DistrictCard extends StatelessWidget {
  const _DistrictCard({required this.district, required this.isDark});
  final DistrictEntity district;
  final bool isDark;

  Color _percentageColor(int pct) {
    if (pct >= 100)
      return isDark ? const Color(0xFF34D399) : const Color(0xFF16A34A);
    if (pct >= 95)
      return isDark ? const Color(0xFF60A5FA) : const Color(0xFF2563EB);
    if (pct >= 85)
      return isDark ? const Color(0xFFFB923C) : const Color(0xFFEA580C);
    return isDark ? const Color(0xFFF87171) : const Color(0xFFDC2626);
  }

  ({Color bg, Color border, Color text}) _statusColors() {
    switch (district.status) {
      case DistrictStatus.excellent:
        return isDark
            ? (
                bg: const Color(0xFF10B981).withValues(alpha: 0.10),
                border: const Color(0xFF34D399).withValues(alpha: 0.20),
                text: const Color(0xFF34D399),
              )
            : (
                bg: const Color(0xFFF0FDF4),
                border: const Color(0xFFBBF7D0),
                text: const Color(0xFF15803D),
              );
      case DistrictStatus.good:
        return isDark
            ? (
                bg: const Color(0xFF3B82F6).withValues(alpha: 0.10),
                border: const Color(0xFF60A5FA).withValues(alpha: 0.20),
                text: const Color(0xFF60A5FA),
              )
            : (
                bg: const Color(0xFFEFF6FF),
                border: const Color(0xFFBFDBFE),
                text: const Color(0xFF1D4ED8),
              );
      case DistrictStatus.warning:
        return isDark
            ? (
                bg: const Color(0xFFF97316).withValues(alpha: 0.10),
                border: const Color(0xFFFB923C).withValues(alpha: 0.20),
                text: const Color(0xFFFB923C),
              )
            : (
                bg: const Color(0xFFFFF7ED),
                border: const Color(0xFFFED7AA),
                text: const Color(0xFFC2410C),
              );
      case DistrictStatus.poor:
        return isDark
            ? (
                bg: const Color(0xFFEF4444).withValues(alpha: 0.10),
                border: const Color(0xFFF87171).withValues(alpha: 0.20),
                text: const Color(0xFFF87171),
              )
            : (
                bg: const Color(0xFFFEF2F2),
                border: const Color(0xFFFECACA),
                text: const Color(0xFFB91C1C),
              );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = _statusColors();
    final dividerColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : const Color(0xFFF3F4F6);

    return GestureDetector(
      onTap: () => context.push('/district/${district.compositeKey}'),
      child: Container(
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
            // Row 1: Name + Chevron
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  district.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF111827),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: isDark
                      ? const Color(0xFF9CA3AF)
                      : const Color(0xFF6B7280),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Row 2: Percentage + Trend
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Capaian',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? const Color(0xFF9CA3AF)
                            : const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${district.percentage}%',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: _percentageColor(district.percentage),
                      ),
                    ),
                  ],
                ),
                Icon(
                  district.trend == DistrictTrend.up
                      ? Icons.trending_up_rounded
                      : Icons.trending_down_rounded,
                  size: 24,
                  color: district.trend == DistrictTrend.up
                      ? (isDark
                            ? const Color(0xFF34D399)
                            : const Color(0xFF16A34A))
                      : (isDark
                            ? const Color(0xFFF87171)
                            : const Color(0xFFDC2626)),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Row 3: Collected / Target (with divider)
            Container(
              padding: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: dividerColor)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Terkumpul',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark
                                ? const Color(0xFF9CA3AF)
                                : const Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          district.collectedFormatted,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Target',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark
                                ? const Color(0xFF9CA3AF)
                                : const Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          district.targetFormatted,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Row 4: Taxpayers info + Status badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${district.taxpayers} Wajib Pajak • ${district.properties} Properti',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark
                          ? const Color(0xFF9CA3AF)
                          : const Color(0xFF4B5563),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.bg,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: colors.border),
                  ),
                  child: Text(
                    district.statusLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: colors.text,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shimmer Widgets ───────────────────────────────────────────────────────────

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

class _ShimmerRow extends StatelessWidget {
  const _ShimmerRow({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ShimmerBox(width: double.infinity, height: 72, radius: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ShimmerBox(width: double.infinity, height: 72, radius: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ShimmerBox(width: double.infinity, height: 72, radius: 20),
        ),
      ],
    );
  }
}

class _ShimmerCards extends StatelessWidget {
  const _ShimmerCards({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        4,
        (i) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _ShimmerBox(width: double.infinity, height: 160, radius: 20),
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.isDark, required this.message});
  final bool isDark;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFFEF4444).withValues(alpha: 0.10)
            : const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 20,
            color: Color(0xFFEF4444),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(fontSize: 13, color: Color(0xFFEF4444)),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Filter Dialog ─────────────────────────────────────────────────────────────

class _FilterDialog extends StatelessWidget {
  const _FilterDialog({required this.isDark, required this.selectedFilter});
  final bool isDark;
  final String selectedFilter;

  static const _filters = [
    (value: 'all', label: 'Semua Kecamatan'),
    (value: 'excellent', label: 'Sangat Baik (>100%)'),
    (value: 'good', label: 'Baik (95-100%)'),
    (value: 'warning', label: 'Perlu Perhatian (85-95%)'),
    (value: 'poor', label: 'Tertinggal (<85%)'),
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF0B0F19) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: isDark
              ? Border.all(color: Colors.white.withValues(alpha: 0.10))
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter Status',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : const Color(0xFF111827),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Icon(
                    Icons.close_rounded,
                    size: 24,
                    color: isDark
                        ? const Color(0xFF9CA3AF)
                        : const Color(0xFF4B5563),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ..._filters.map((f) {
              final isSelected = selectedFilter == f.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GestureDetector(
                  onTap: () {
                    context.read<DistrictsBloc>().add(
                      DistrictsFilterChanged(f.value),
                    );
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? (isDark
                                ? const Color(
                                    0xFF00E5FF,
                                  ).withValues(alpha: 0.15)
                                : const Color(
                                    0xFF1A56DB,
                                  ).withValues(alpha: 0.08))
                          : (isDark
                                ? Colors.white.withValues(alpha: 0.05)
                                : const Color(0xFFF9FAFB)),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? (isDark
                                  ? const Color(
                                      0xFF00E5FF,
                                    ).withValues(alpha: 0.40)
                                  : const Color(
                                      0xFF1A56DB,
                                    ).withValues(alpha: 0.30))
                            : (isDark
                                  ? Colors.white.withValues(alpha: 0.10)
                                  : const Color(0xFFE5E7EB)),
                      ),
                    ),
                    child: Text(
                      f.label,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: isSelected
                            ? (isDark ? Colors.white : const Color(0xFF111827))
                            : (isDark
                                  ? const Color(0xFF9CA3AF)
                                  : const Color(0xFF4B5563)),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
