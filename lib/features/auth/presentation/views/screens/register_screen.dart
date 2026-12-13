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
import '../widgets/register/register_footer.dart';
import '../widgets/register/register_form.dart';
import '../widgets/register/register_header.dart';

/// Screen coordinating the workshop registration workflow.
class RegisterScreen extends ConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSubmitting = ref.watch(
      registerViewModelProvider.select((s) => s.isSubmitting),
    );
    final errorMessage = ref.watch(
      registerViewModelProvider.select((s) => s.failure?.message),
    );
    ref.listen(registerViewModelProvider, (previous, next) {
      if (next.failure != null && previous?.failure != next.failure) {
        context.showErrorSnackbar(next.failure!.message);
      } else if (next.isSuccess && previous?.isSuccess != true) {
        context.showSuccessSnackbar('تم استلام طلب تسجيل الورشة محليًا');
        context.go(
          AppRoutes.registrationStatus,
          extra: RegistrationStatusType.pending,
        );
      }
    });

    return Theme(
      data: lightTheme.copyWith(
        colorScheme: lightTheme.colorScheme.copyWith(surface: AppColors.white),
      ),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
          elevation: 0,
          automaticallyImplyLeading: false,
          leading: IconButton(
            tooltip: 'العودة إلى تسجيل الدخول',
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(AppRoutes.login),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(
              height: 1,
              color: AppColors.outline.withAlpha(60),
            ),
          ),
        ),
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 24,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: (constraints.maxHeight - 48).clamp(
                            0,
                            double.infinity,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const RegisterHeader(),
                                const Gap(14),
                                RegisterForm(
                                  isSubmitting: isSubmitting,
                                  errorMessage: errorMessage,
                                  onSubmit: ref
                                      .read(registerViewModelProvider.notifier)
                                      .submit,
                                ),
                              ],
                            ),
                            const Gap(36),
                            RegisterFooter(
                              onLoginTap: () => context.go(AppRoutes.login),
                            ),
                          ],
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
