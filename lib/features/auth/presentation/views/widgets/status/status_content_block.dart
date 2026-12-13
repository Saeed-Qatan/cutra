import 'package:cutra/features/auth/presentation/view_models/registration_status_state.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';


/// Renders the headline and explanatory body copy for the active status.
class StatusContentBlock extends StatelessWidget {
  final RegistrationStatusType status;

  const StatusContentBlock({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final isPending = status == RegistrationStatusType.pending;

    final title =
        isPending ? 'طلبك قيد المراجعة' : 'تعذر قبول طلب التسجيل';
    final primaryDesc =
        isPending
            ? 'تم استلام طلب تسجيل ورشتك بنجاح. سيتم مراجعة البيانات من قبل الإدارة، وستتمكن من استخدام التطبيق بعد الموافقة.'
            : 'نعتذر، لم تتم الموافقة على طلب تسجيل الورشة في الوقت الحالي.';
    final secondaryDesc =
        isPending
            ? 'يمكنك التواصل مع الدعم في حال احتجت إلى المساعدة.'
            : 'يمكنك التواصل مع فريق الدعم لمعرفة المزيد.';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
            letterSpacing: -0.3,
            height: 1.25,
          ),
        ),
        const Gap(12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 310),
          child: Text(
            primaryDesc,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xFF4B5563),
              height: 1.6,
            ),
          ),
        ),
        const Gap(12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 290),
          child: Text(
            secondaryDesc,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w400,
              color: Color(0xFF9CA3AF),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

