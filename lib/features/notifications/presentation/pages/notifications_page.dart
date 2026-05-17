import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:dashboard_pad/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:dashboard_pad/features/notifications/domain/entities/notification_entity.dart';
import 'package:dashboard_pad/features/notifications/domain/use_cases/get_notifications_use_case.dart';
import 'package:dashboard_pad/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:dashboard_pad/features/notifications/presentation/bloc/notification_event_state.dart';

// ── Entry-point ───────────────────────────────────────────────────────────────

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  late final NotificationBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = NotificationBloc(
      getNotificationsUseCase:
          GetNotificationsUseCase(const NotificationRepositoryImpl()),
    )..add(const NotificationFetchRequested());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: const _NotificationsView(),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _NotificationsView extends StatelessWidget {
  const _NotificationsView();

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
            child: BlocBuilder<NotificationBloc, NotificationState>(
              builder: (context, state) {
                if (state.isLoading && state.notifications.isEmpty) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: isDark ? const Color(0xFF00E5FF) : const Color(0xFF1A56DB),
                    ),
                  );
                }

                if (state.error != null && state.notifications.isEmpty) {
                  return Center(
                    child: Text(
                      state.error!,
                      style: TextStyle(
                          color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563)),
                    ),
                  );
                }

                if (state.notifications.isEmpty) {
                  return Center(
                    child: Text(
                      'Tidak ada notifikasi',
                      style: TextStyle(
                          color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563)),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                  itemCount: state.notifications.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = state.notifications[index];
                    return _NotificationCard(isDark: isDark, notification: item);
                  },
                );
              },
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
        child: Row(
          children: [
            GestureDetector(
              onTap: () => context.pop(),
              child: Icon(Icons.arrow_back_ios_new_rounded,
                  size: 20, color: isDark ? Colors.white : const Color(0xFF111827)),
            ),
            const SizedBox(width: 12),
            Text(
              'Notifikasi',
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

// ── Notification Card ─────────────────────────────────────────────────────────

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.isDark, required this.notification});
  final bool isDark;
  final NotificationEntity notification;

  IconData _getIconData(String type) {
    switch (type) {
      case 'check_circle':
        return Icons.check_circle_outline_rounded;
      case 'alert_circle':
        return Icons.error_outline_rounded;
      case 'clock':
        return Icons.access_time_rounded;
      case 'info':
      default:
        return Icons.info_outline_rounded;
    }
  }

  ({Color bg, Color icon, Color darkBg, Color darkBorder}) _getColorClasses(String colorType) {
    switch (colorType) {
      case 'emerald':
        return (
          bg: const Color(0xFFECFDF5),
          icon: const Color(0xFF059669),
          darkBg: const Color(0xFF10B981).withValues(alpha: 0.10),
          darkBorder: const Color(0xFF34D399).withValues(alpha: 0.20),
        );
      case 'orange':
        return (
          bg: const Color(0xFFFFF7ED),
          icon: const Color(0xFFEA580C),
          darkBg: const Color(0xFFF97316).withValues(alpha: 0.10),
          darkBorder: const Color(0xFFFB923C).withValues(alpha: 0.20),
        );
      case 'blue':
      default:
        return (
          bg: const Color(0xFFEFF6FF),
          icon: const Color(0xFF2563EB),
          darkBg: const Color(0xFF3B82F6).withValues(alpha: 0.10),
          darkBorder: const Color(0xFF60A5FA).withValues(alpha: 0.20),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = _getColorClasses(notification.colorType);
    final iconData = _getIconData(notification.iconType);

    final avatarBg = isDark ? colors.darkBg : colors.bg;
    final avatarBorder = isDark ? Border.all(color: colors.darkBorder) : null;
    
    // Actually react uses text-{color}-400 for dark mode, text-{color}-600 for light mode
    // We'll just use the derived color (which is based on 600) and lighten it for dark mode or just use predefined:
    final actualIconColor = isDark
        ? (notification.colorType == 'emerald'
            ? const Color(0xFF34D399)
            : notification.colorType == 'orange'
                ? const Color(0xFFFB923C)
                : const Color(0xFF60A5FA))
        : colors.icon;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.10)) : null,
        boxShadow: isDark
            ? null
            : [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 6)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: avatarBg,
              shape: BoxShape.circle,
              border: avatarBorder,
            ),
            child: Icon(iconData, size: 20, color: actualIconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  notification.message,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  notification.time,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? const Color(0xFF6B7280) : const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
