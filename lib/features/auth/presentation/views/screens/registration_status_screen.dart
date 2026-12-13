import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../../app/router/app_routes.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/theme/light_theme.dart';
import '../../../../../core/utils/awesome_snackbar_extensions.dart';
import '../../../providers/auth_providers.dart';
import '../../view_models/registration_status_state.dart';
import '../widgets/common/grid_background_painter.dart';
import '../widgets/common/technical_corner_marks.dart';
import '../widgets/status/status_actions_footer.dart';
import '../widgets/status/status_badge_icon.dart';
import '../widgets/status/status_content_block.dart';
import '../widgets/status/status_spec_footer.dart';

/// Screen coordinating the workshop registration verification gate (pending / rejected).
class RegistrationStatusScreen extends ConsumerStatefulWidget {
  final RegistrationStatusType? initialStatus;

  const RegistrationStatusScreen({super.key, this.initialStatus});

  @override
  ConsumerState<RegistrationStatusScreen> createState() =>
      _RegistrationStatusScreenState();
}

class _RegistrationStatusScreenState
    extends ConsumerState<RegistrationStatusScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.initialStatus != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref
            .read(registrationStatusNotifierProvider.notifier)
            .setStatus(widget.initialStatus!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = ref.watch(
      registrationStatusNotifierProvider.select((s) => s.status),
    );
    final isLoading = ref.watch(
      registrationStatusNotifierProvider.select((s) => s.isLoading),
    );

    return Theme(
      data: lightTheme.copyWith(
        colorScheme: lightTheme.colorScheme.copyWith(surface: AppColors.white),
      ),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Stack(
          children: [
            const Positioned.fill(
              child: CustomPaint(
                painter: GridBackgroundPainter(color: Color(0x0900439B)),
              ),
            ),
            const TechnicalCornerMarks(),
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: LayoutBuilder(
                    builder: (context, constraints) => SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 24,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: 12),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 32,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Tooltip(
                                      message: 'انقر للتبديل بين الحالتين',
                                      child: GestureDetector(
                                        onTap: () => ref
                                            .read(
                                              registrationStatusNotifierProvider
                                                  .notifier,
                                            )
                                            .toggleStatus(),
                                        child: StatusBadgeIcon(status: status),
                                      ),
                                    ),
                                    const Gap(24),
                                    StatusContentBlock(status: status),
                                  ],
                                ),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  StatusActionsFooter(
                                    isLoading: isLoading,
                                    onContactSupport: () async {
                                      await ref
                                          .read(
                                            registrationStatusNotifierProvider
                                                .notifier,
                                          )
                                          .contactSupport();
                                      if (context.mounted) {
                                        context.showSuccessSnackbar(
                                          'تم فتح قناة التواصل مع فريق الدعم',
                                        );
                                      }
                                    },
                                    onLogout: () async {
                                      await ref
                                          .read(
                                            registrationStatusNotifierProvider
                                                .notifier,
                                          )
                                          .logout();
                                      if (context.mounted) {
                                        context.go(AppRoutes.login);
                                      }
                                    },
                                  ),
                                  const Gap(16),
                                  StatusSpecFooter(status: status),
                                ],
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
          ],
        ),
      ),
    );
  }
}
