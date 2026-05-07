import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:dashboard_pad/features/operational/data/repositories/activity_detail_repository_impl.dart';
import 'package:dashboard_pad/features/operational/domain/entities/activity_detail_entity.dart';
import 'package:dashboard_pad/features/operational/domain/use_cases/get_activity_detail_use_case.dart';
import 'package:dashboard_pad/features/operational/presentation/bloc/activity_detail_bloc.dart';
import 'package:dashboard_pad/features/operational/presentation/bloc/activity_detail_event_state.dart';

// ── Entry-point ───────────────────────────────────────────────────────────────

class ActivityDetailPage extends StatelessWidget {
  const ActivityDetailPage({super.key, required this.activityId});
  final int activityId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ActivityDetailBloc(
        getActivityDetailUseCase:
            GetActivityDetailUseCase(const ActivityDetailRepositoryImpl()),
      )..add(ActivityDetailFetchRequested(activityId)),
      child: const _ActivityDetailView(),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _ActivityDetailView extends StatelessWidget {
  const _ActivityDetailView();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0B0F19) : const Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: bg,
      body: BlocBuilder<ActivityDetailBloc, ActivityDetailState>(
        builder: (context, state) {
          return switch (state) {
            ActivityDetailInitial() || ActivityDetailLoading() => Scaffold(
                backgroundColor: bg,
                body: Column(
                  children: [
                    _AppBar(isDark: isDark),
                    Expanded(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ActivityDetailFailure(:final message) => Scaffold(
                backgroundColor: bg,
                body: Column(
                  children: [
                    _AppBar(isDark: isDark),
                    Expanded(
                      child: Center(
                        child: Text(
                          message,
                          style: TextStyle(
                            color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ActivityDetailLoaded(:final detail) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _AppBar(isDark: isDark),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _UserCard(isDark: isDark, activity: detail),
                          const SizedBox(height: 20),
                          _DescriptionCard(isDark: isDark, activity: detail),
                          const SizedBox(height: 20),
                          _DetailsInfoCard(isDark: isDark, activity: detail),
                          const SizedBox(height: 20),
                          _ChangesCard(isDark: isDark, activity: detail),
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
          children: [
            GestureDetector(
              onTap: () => context.pop(),
              child: Icon(Icons.arrow_back_ios_new_rounded,
                  size: 20, color: isDark ? Colors.white : const Color(0xFF111827)),
            ),
            const SizedBox(width: 12),
            Text(
              'Detail Aktivitas',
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

// ── User Card ─────────────────────────────────────────────────────────────────

class _UserCard extends StatelessWidget {
  const _UserCard({required this.isDark, required this.activity});
  final bool isDark;
  final ActivityDetailEntity activity;

  @override
  Widget build(BuildContext context) {
    return _Card(
      isDark: isDark,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Color(activity.colorHex),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                activity.initials,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.user,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF111827)),
                ),
                const SizedBox(height: 4),
                Text(
                  activity.action,
                  style: TextStyle(fontSize: 14, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563)),
                ),
                const SizedBox(height: 8),
                Text(
                  activity.timestamp,
                  style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF6B7280) : const Color(0xFF9CA3AF)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Description Card ──────────────────────────────────────────────────────────

class _DescriptionCard extends StatelessWidget {
  const _DescriptionCard({required this.isDark, required this.activity});
  final bool isDark;
  final ActivityDetailEntity activity;

  @override
  Widget build(BuildContext context) {
    return _Card(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Deskripsi',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF111827)),
          ),
          const SizedBox(height: 12),
          Text(
            activity.fullDescription,
            style: TextStyle(fontSize: 14, height: 1.6, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563)),
          ),
        ],
      ),
    );
  }
}

// ── Details Info Card ─────────────────────────────────────────────────────────

class _DetailsInfoCard extends StatelessWidget {
  const _DetailsInfoCard({required this.isDark, required this.activity});
  final bool isDark;
  final ActivityDetailEntity activity;

  @override
  Widget build(BuildContext context) {
    return _Card(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informasi Detail',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF111827)),
          ),
          const SizedBox(height: 16),
          _InfoRow(
            isDark: isDark,
            icon: Icons.location_on_outlined,
            label: 'Lokasi',
            value: activity.location,
          ),
          const SizedBox(height: 16),
          _InfoRow(
            isDark: isDark,
            icon: Icons.calendar_today_outlined,
            label: 'Waktu',
            value: activity.date,
          ),
          const SizedBox(height: 16),
          _InfoRow(
            isDark: isDark,
            icon: Icons.insert_drive_file_outlined,
            label: 'ID Properti',
            value: activity.propertyId,
            isMono: true,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.isDark,
    required this.icon,
    required this.label,
    required this.value,
    this.isMono = false,
  });
  final bool isDark;
  final IconData icon;
  final String label;
  final String value;
  final bool isMono;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF6B7280) : const Color(0xFF9CA3AF)),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: isMono ? 'monospace' : null,
                  color: isDark ? Colors.white : const Color(0xFF111827),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Changes Card ──────────────────────────────────────────────────────────────

class _ChangesCard extends StatelessWidget {
  const _ChangesCard({required this.isDark, required this.activity});
  final bool isDark;
  final ActivityDetailEntity activity;

  @override
  Widget build(BuildContext context) {
    return _Card(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Perubahan Data',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF111827)),
          ),
          const SizedBox(height: 16),
          ...activity.changes.map((change) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.05) : const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        change.field,
                        style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280)),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            change.oldValue,
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark ? const Color(0xFF6B7280) : const Color(0xFF9CA3AF),
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Icon(Icons.arrow_forward_rounded,
                                size: 16, color: isDark ? const Color(0xFF6B7280) : const Color(0xFF9CA3AF)),
                          ),
                          Text(
                            change.newValue,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

// ── Shared Card Widget ────────────────────────────────────────────────────────

class _Card extends StatelessWidget {
  const _Card({required this.isDark, required this.child});
  final bool isDark;
  final Widget child;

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
      child: child,
    );
  }
}
