import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../constants/colors.dart';
import '../theme/app_theme.dart';

enum _BannerTone { success, error, warning }

/// Displays top geometric Cutra notifications for success, error, and warning.
extension AwesomeSnackbarBuildContext on BuildContext {
  static OverlayEntry? _activeEntry;
  static Timer? _dismissTimer;

  void showSuccessSnackbar(String message) {
    _showTopBanner(
      title: 'نجاح',
      message: message,
      tone: _BannerTone.success,
    );
  }

  void showErrorSnackbar(String message) {
    _showTopBanner(
      title: 'خطأ',
      message: message,
      tone: _BannerTone.error,
    );
  }

  void showWarningSnackbar(String message) {
    _showTopBanner(
      title: 'تحذير',
      message: message,
      tone: _BannerTone.warning,
    );
  }

  void _showTopBanner({
    required String title,
    required String message,
    required _BannerTone tone,
  }) {
    final overlay = Overlay.maybeOf(this, rootOverlay: true);
    if (overlay == null) return;

    _dismissActive();

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => _TopNotificationBanner(
        title: title,
        message: message,
        tone: tone,
        onDismiss: () {
          if (_activeEntry == entry) {
            _dismissActive();
          } else if (entry.mounted) {
            entry.remove();
          }
        },
      ),
    );

    _activeEntry = entry;
    overlay.insert(entry);
    _dismissTimer = Timer(const Duration(milliseconds: 2600), _dismissActive);
  }

  static void _dismissActive() {
    _dismissTimer?.cancel();
    _dismissTimer = null;
    final current = _activeEntry;
    _activeEntry = null;
    if (current != null && current.mounted) {
      current.remove();
    }
  }
}

class _TopNotificationBanner extends StatelessWidget {
  final String title;
  final String message;
  final _BannerTone tone;
  final VoidCallback onDismiss;

  const _TopNotificationBanner({
    required this.title,
    required this.message,
    required this.tone,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final (accent, background, border, icon) = switch (tone) {
      _BannerTone.success => (
        AppColors.success,
        const Color(0xFFF2FBF5),
        const Color(0x4D219653),
        Icons.check_circle_outline_rounded,
      ),
      _BannerTone.error => (
        AppColors.error,
        const Color(0xFFFFF4F2),
        const Color(0x4DD92D20),
        Icons.error_outline_rounded,
      ),
      _BannerTone.warning => (
        const Color(0xFFD97706),
        const Color(0xFFFFFBEB),
        const Color(0x4DD97706),
        Icons.info_outline_rounded,
      ),
    };

    final topInset = MediaQuery.paddingOf(context).top;

    return Positioned(
      top: topInset + 12,
      left: 16,
      right: 16,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) => Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, -16 * (1 - value)),
                child: child,
              ),
            ),
            child: Dismissible(
              key: ValueKey('$tone-$title-$message'),
              direction: DismissDirection.up,
              onDismissed: (_) => onDismiss(),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    color: background,
                    borderRadius: BorderRadius.circular(AppSizes.radius),
                    border: Border.all(color: border),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: accent.withAlpha(24),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(icon, size: 18, color: accent),
                        ),
                        const Gap(10),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: accent,
                                  height: 1.2,
                                ),
                              ),
                              const Gap(2),
                              Text(
                                message,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.ink,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: onDismiss,
                          tooltip: 'إغلاق',
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 16,
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
