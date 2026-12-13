import 'package:flutter/material.dart';

/// Renders the top metadata header bar for Splash screen (`VER. 1.0` & `ENG-TOOL`).
class SplashHeaderBar extends StatelessWidget {
  const SplashHeaderBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textStyle = TextStyle(
      fontSize: 12,
      fontFamily: 'IBMPlexSans',
      fontWeight: FontWeight.w500,
      letterSpacing: 2.0,
      color: colorScheme.onSurfaceVariant,
    );

    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('VER. 1.0', style: textStyle),
          Text('ENG-TOOL', style: textStyle),
        ],
      ),
    );
  }
}
