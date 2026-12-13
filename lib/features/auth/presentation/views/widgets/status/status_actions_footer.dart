import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/theme/app_theme.dart';

/// Renders the primary Support action and secondary Logout button.
class StatusActionsFooter extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onContactSupport;
  final VoidCallback onLogout;

  const StatusActionsFooter({
    super.key,
    required this.isLoading,
    required this.onContactSupport,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: isLoading ? null : onContactSupport,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF171717),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radius),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child: isLoading
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.headset_mic_outlined,
                        size: 18,
                        color: Color(0xFFD1D5DB),
                      ),
                      Gap(8),
                      Text(
                        'تواصل مع الدعم',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        const Gap(8),
        SizedBox(
          height: 42,
          child: TextButton(
            onPressed: isLoading ? null : onLogout,
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF4B5563),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radius),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.logout_rounded,
                  size: 16,
                  color: Color(0xFF9CA3AF),
                ),
                Gap(8),
                Text(
                  'تسجيل الخروج',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
