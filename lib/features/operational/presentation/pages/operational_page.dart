import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:dashboard_pad/features/operational/data/repositories/operational_repository_impl.dart';
import 'package:dashboard_pad/features/operational/domain/entities/activity_entity.dart';
import 'package:dashboard_pad/features/operational/domain/use_cases/get_activities_use_case.dart';
import 'package:dashboard_pad/features/operational/presentation/bloc/operational_bloc.dart';
import 'package:dashboard_pad/features/operational/presentation/bloc/operational_event_state.dart';

// ── Entry-point ───────────────────────────────────────────────────────────────

class OperationalPage extends StatelessWidget {
  const OperationalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OperationalBloc(
        getActivitiesUseCase: GetActivitiesUseCase(const OperationalRepositoryImpl()),
      )..add(const OperationalFetchRequested()),
      child: const _OperationalView(),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _OperationalView extends StatelessWidget {
  const _OperationalView();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0B0F19) : const Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: bg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  _SearchAndFilter(isDark: isDark),
                  const SizedBox(height: 20),
                  _ActivityList(isDark: isDark),
                ],
              ),
            ),
          ),
        ],
      ),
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
        child: Text(
          'Aktivitas Operasional',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : const Color(0xFF111827),
          ),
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
    return Row(
      children: [
        Expanded(
          child: _Card(
            isDark: isDark,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Properti Sudah Disurvei',
                    style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280))),
                const SizedBox(height: 8),
                Text('847',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF111827))),
                const SizedBox(height: 8),
                Text('dari 892 total properti',
                    style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF34D399) : const Color(0xFF16A34A))),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _Card(
            isDark: isDark,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Data Diperbarui Minggu Ini',
                    style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280))),
                const SizedBox(height: 8),
                Text('67',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF111827))),
                const SizedBox(height: 8),
                Text('+12 dari minggu lalu',
                    style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF00E5FF) : const Color(0xFF2563EB))),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ── Search & Filter ───────────────────────────────────────────────────────────

class _SearchAndFilter extends StatelessWidget {
  const _SearchAndFilter({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _Card(
            isDark: isDark,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.search_rounded, size: 20, color: isDark ? const Color(0xFF6B7280) : const Color(0xFF9CA3AF)),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    onChanged: (val) {
                      context.read<OperationalBloc>().add(OperationalSearchQueryChanged(val));
                    },
                    style: TextStyle(fontSize: 14, color: isDark ? Colors.white : const Color(0xFF111827)),
                    decoration: InputDecoration(
                      hintText: 'Cari aktivitas...',
                      hintStyle: TextStyle(color: isDark ? const Color(0xFF6B7280) : const Color(0xFF9CA3AF)),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: () => _showFilterDialog(context, isDark),
          child: _Card(
            isDark: isDark,
            padding: const EdgeInsets.all(12),
            child: Icon(Icons.tune_rounded, size: 20, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563)),
          ),
        ),
      ],
    );
  }

  void _showFilterDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (_) {
        return BlocProvider.value(
          value: context.read<OperationalBloc>(),
          child: _FilterDialog(isDark: isDark),
        );
      },
    );
  }
}

class _FilterDialog extends StatelessWidget {
  const _FilterDialog({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OperationalBloc, OperationalState>(
      builder: (context, state) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0B0F19) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.10)) : null,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Filter Aktivitas',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF111827))),
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Icon(Icons.close_rounded, size: 24, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563)),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _FilterOption(
                  isDark: isDark,
                  label: 'Semua Aktivitas',
                  isSelected: state.selectedFilter == 'all',
                  onTap: () {
                    context.read<OperationalBloc>().add(const OperationalFilterChanged('all'));
                    context.pop();
                  },
                ),
                const SizedBox(height: 12),
                _FilterOption(
                  isDark: isDark,
                  label: 'Aktivitas Terbaru',
                  isSelected: state.selectedFilter == 'recent',
                  onTap: () {
                    context.read<OperationalBloc>().add(const OperationalFilterChanged('recent'));
                    context.pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FilterOption extends StatelessWidget {
  const _FilterOption({
    required this.isDark,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });
  final bool isDark;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bgColor = isSelected
        ? (isDark ? const Color(0xFF00E5FF).withValues(alpha: 0.20) : const Color(0xFF1A56DB).withValues(alpha: 0.10))
        : (isDark ? Colors.white.withValues(alpha: 0.05) : const Color(0xFFF9FAFB));
    final borderColor = isSelected
        ? (isDark ? const Color(0xFF00E5FF).withValues(alpha: 0.30) : const Color(0xFF1A56DB).withValues(alpha: 0.30))
        : (isDark ? Colors.white.withValues(alpha: 0.10) : const Color(0xFFE5E7EB));
    final textColor = isSelected
        ? (isDark ? Colors.white : const Color(0xFF111827))
        : (isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563));

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label, style: TextStyle(fontSize: 14, color: textColor)),
      ),
    );
  }
}

// ── Activity List ─────────────────────────────────────────────────────────────

class _ActivityList extends StatelessWidget {
  const _ActivityList({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OperationalBloc, OperationalState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Center(
            child: CircularProgressIndicator(color: isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB)),
          );
        }

        if (state.error != null) {
          return Center(
            child: Text(state.error!, style: TextStyle(color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563))),
          );
        }

        final activities = state.filteredActivities;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                'Aktivitas Terbaru ${state.searchQuery.isNotEmpty ? '(${activities.length} hasil)' : ''}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isDark ? const Color(0xFFD1D5DB) : const Color(0xFF374151),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (activities.isEmpty)
              _Card(
                isDark: isDark,
                padding: const EdgeInsets.all(32),
                child: Center(
                  child: Text('Tidak ada aktivitas ditemukan',
                      style: TextStyle(fontSize: 14, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563))),
                ),
              )
            else
              ...activities.map((activity) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ActivityItem(isDark: isDark, activity: activity),
                  )),
          ],
        );
      },
    );
  }
}

class _ActivityItem extends StatelessWidget {
  const _ActivityItem({required this.isDark, required this.activity});
  final bool isDark;
  final ActivityEntity activity;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/activity/${activity.id}');
      },
      child: _Card(
        isDark: isDark,
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color(activity.colorHex),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(activity.initials,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(activity.user,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF111827))),
                  const SizedBox(height: 4),
                  Text(activity.action,
                      style: TextStyle(fontSize: 14, height: 1.5, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563))),
                  const SizedBox(height: 8),
                  Text(activity.timestamp,
                      style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF6B7280) : const Color(0xFF9CA3AF))),
                ],
              ),
            ),
          ],
        ),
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
        border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.10)) : null,
        boxShadow: isDark ? null : [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 6)],
      ),
      child: child,
    );
  }
}
