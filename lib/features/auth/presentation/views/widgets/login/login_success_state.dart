import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/constants/colors.dart';

/// Full-screen success state widget displayed after successful login validation.
class LoginSuccessState extends StatelessWidget {
  /// Called when the user taps the reset button.
  final VoidCallback? onReset;

  const LoginSuccessState({super.key, this.onReset});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(
          Icons.check_circle_outline,
          size: 42,
          color: AppColors.success,
        ),
        const Gap(12),
        Text(
          'اكتمل التحقق من البيانات محليًا',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const Gap(8),
        Text(
          'لم يتم تسجيل الدخول إلى الخادم بعد',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const Gap(16),
        TextButton.icon(
          onPressed: onReset,
          icon: const Icon(Icons.arrow_back),
          label: const Text('العودة لنموذج الدخول'),
        ),
      ],
    );
  }
}
