import 'package:cutra/features/auth/presentation/view_models/registration_status_state.dart';
import 'package:flutter/material.dart';


/// Renders the technical gate specification tagline at the bottom of the screen.
class StatusSpecFooter extends StatelessWidget {
  final RegistrationStatusType status;

  const StatusSpecFooter({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final specText =
        status == RegistrationStatusType.pending
            ? 'CUTRA VERIFICATION GATE  •  SPEC 1.0'
            : 'SPEC 1.0  •  CUTRA VERIFICATION STATUS';

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Text(
        specText,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: Color(0xFF9CA3AF),
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}

