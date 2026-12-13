import 'package:cutra/features/auth/presentation/view_models/registration_status_state.dart';
import 'package:flutter/material.dart';

/// Renders the state badge icon with industrial styling and ambient status dot.
class StatusBadgeIcon extends StatelessWidget {
  final RegistrationStatusType status;

  const StatusBadgeIcon({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final isPending = status == RegistrationStatusType.pending;

    final badgeBg =
        isPending ? const Color(0x1AD97706) : const Color(0xFFFFF1F2);
    final badgeBorder =
        isPending ? const Color(0x33D97706) : const Color(0xB3FECDD3);
    final iconColor =
        isPending ? const Color(0xFFD97706) : const Color(0xFFE11D48);
    final dotColor =
        isPending ? const Color(0xFFF59E0B) : const Color(0xFFF43F5E);
    final iconData =
        isPending ? Icons.access_time_rounded : Icons.close_rounded;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: badgeBorder),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0A000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Icon(iconData, size: 34, color: iconColor),
        ),
        Positioned(
          top: -2,
          right: -2,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

