import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/constants/app_assets.dart';

/// Branding header block specific to the Login page.
class LoginIdentity extends StatelessWidget {
  const LoginIdentity({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final metadata = TextStyle(
      fontFamily: 'monospace',
      fontSize: 11,
      color: colors.onSurfaceVariant,
    );
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(top: 8, bottom: 12),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: colors.outlineVariant)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox.square(
                    dimension: 6,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Color(0xFF2F80ED),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const Gap(6),
                  Text('AUTH-PORTAL', style: metadata),
                ],
              ),
              Text('VER. 1.0', style: metadata),
            ],
          ),
        ),
        const Gap(24),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: SvgPicture.asset(
            AppAssets.appIcon,
            width: 56,
            height: 56,
            semanticsLabel: 'Cutra app icon',
          ),
        ),
        const Gap(8),
        Text(
          'Cutra',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: colors.onSurface,
          ),
        ),
        const Gap(6),
        SizedBox(
          width: 24,
          height: 2,
          child: ColoredBox(color: colors.outlineVariant),
        ),
      ],
    );
  }
}
