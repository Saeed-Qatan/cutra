import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

/// Renders status dots and technical architecture description at the bottom of Splash screen.
class SplashFooterIndicator extends StatelessWidget {
  const SplashFooterIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: const [_StatusDots(), Gap(10), _TechnicalDescription()],
    );
  }
}

class _StatusDots extends StatelessWidget {
  const _StatusDots();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _Dot(color: colorScheme.primary),
        const Gap(6),
        _Dot(color: colorScheme.outlineVariant),
        const Gap(6),
        _Dot(color: colorScheme.outlineVariant),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;

  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _TechnicalDescription extends StatelessWidget {
  const _TechnicalDescription();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Text(
      'أداة هندسية لتقطيع الزجاج',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: 'IBMPlexSansArabic',
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurfaceVariant,
        letterSpacing: 0.2,
      ),
    );
  }
}
