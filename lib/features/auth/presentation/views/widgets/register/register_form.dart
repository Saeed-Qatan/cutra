import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/widgets/common/custom_button.dart';
import '../../../../../../core/widgets/common/custom_text_field.dart';
import '../../../../../../core/utils/awesome_snackbar_extensions.dart';
import '../../../../../../core/utils/app_validators.dart';
import '../../../../domain/models/auth_models.dart';

/// Presentation form for workshop registration derived from HTML design.
class RegisterForm extends StatefulWidget {
  final bool isSubmitting;
  final String? errorMessage;
  final Future<void> Function(RegisterModel request) onSubmit;

  const RegisterForm({
    super.key,
    required this.isSubmitting,
    this.errorMessage,
    required this.onSubmit,
  });

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _workshopNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _fieldFocusNodes = List.generate(6, (_) => FocusNode());

  String? Function(String?) get _workshopValidator =>
      AppValidators.required('اسم الورشة');

  String? Function(String?) get _addressValidator =>
      AppValidators.required('عنوان الورشة');

  String? _confirmPasswordValidator(String? value) =>
      AppValidators.passwordConfirmation(value, _passwordController.text);

  @override
  void dispose() {
    _workshopNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    for (final node in _fieldFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildWorkshopField(),
          const Gap(10),
          CustomTextField(
            label: 'رقم الهاتف',
            hintText: 'أدخل رقم الهاتف',
            prefixIcon: Icons.phone_outlined,
            enabled: !widget.isSubmitting,
            controller: _phoneController,
            focusNode: _fieldFocusNodes[1],
            textDirection: TextDirection.ltr,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.telephoneNumber],
            validator: AppValidators.phone,
          ),
          const Gap(10),
          CustomTextField(
            label: 'البريد الإلكتروني',
            hintText: 'أدخل البريد الإلكتروني',
            prefixIcon: Icons.mail_outline,
            enabled: !widget.isSubmitting,
            controller: _emailController,
            focusNode: _fieldFocusNodes[2],
            textDirection: TextDirection.ltr,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
            validator: AppValidators.email,
          ),
          const Gap(10),
          CustomTextField(
            label: 'العنوان',
            hintText: 'أدخل عنوان الورشة',
            prefixIcon: Icons.location_on_outlined,
            enabled: !widget.isSubmitting,
            controller: _addressController,
            focusNode: _fieldFocusNodes[3],
            textInputAction: TextInputAction.next,
            validator: _addressValidator,
          ),
          const Gap(10),
          _buildPasswordsRow(),
          if (widget.errorMessage != null) ...[
            const Gap(10),
            Text(
              widget.errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const Gap(14),
          CustomButton(
            text: 'التحقق من بيانات الورشة',
            isLoading: widget.isSubmitting,
            trailingIcon: const Icon(
              Icons.arrow_back,
              textDirection: TextDirection.ltr,
              size: 18,
              color: Colors.white,
            ),
            onPressed: widget.isSubmitting ? null : _submit,
          ),
        ],
      ),
    );
  }

  Widget _buildWorkshopField() {
    return CustomTextField(
      label: 'اسم الورشة',
      hintText: 'أدخل اسم الورشة',
      prefixIcon: Icons.storefront_outlined,
      enabled: !widget.isSubmitting,
      controller: _workshopNameController,
      focusNode: _fieldFocusNodes[0],
      textInputAction: TextInputAction.next,
      validator: _workshopValidator,
    );
  }

  Widget _buildPasswordsRow() {
    final fields = <Widget>[
      CustomTextField(
        label: 'كلمة المرور',
        hintText: '••••••••',
        prefixIcon: Icons.lock_outline,
        isPassword: true,
        enabled: !widget.isSubmitting,
        controller: _passwordController,
        focusNode: _fieldFocusNodes[4],
        textInputAction: TextInputAction.next,
        autofillHints: const [AutofillHints.newPassword],
        validator: AppValidators.strongPassword,
      ),
      CustomTextField(
        label: 'تأكيد كلمة المرور',
        hintText: '••••••••',
        prefixIcon: Icons.lock_outline,
        isPassword: true,
        enabled: !widget.isSubmitting,
        controller: _confirmPasswordController,
        focusNode: _fieldFocusNodes[5],
        textInputAction: TextInputAction.done,
        autofillHints: const [AutofillHints.newPassword],
        onFieldSubmitted: (_) => _submit(),
        validator: _confirmPasswordValidator,
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final largeText = MediaQuery.textScalerOf(context).scale(13) > 16;
        if (constraints.maxWidth < 460 || largeText) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [fields[0], const Gap(10), fields[1]],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: fields[0]),
            const Gap(8),
            Expanded(child: fields[1]),
          ],
        );
      },
    );
  }

  Future<void> _submit() async {
    if (widget.isSubmitting) return;
    if (!_formKey.currentState!.validate()) {
      final fields = [
        (_workshopNameController, _fieldFocusNodes[0], _workshopValidator),
        (_phoneController, _fieldFocusNodes[1], AppValidators.phone),
        (_emailController, _fieldFocusNodes[2], AppValidators.email),
        (_addressController, _fieldFocusNodes[3], _addressValidator),
        (_passwordController, _fieldFocusNodes[4], AppValidators.strongPassword),
        (
          _confirmPasswordController,
          _fieldFocusNodes[5],
          _confirmPasswordValidator,
        ),
      ];
      for (final (controller, node, validator) in fields) {
        if (validator(controller.text) == null) continue;
        node.requestFocus();
        final fieldContext = node.context;
        if (fieldContext != null) {
          Scrollable.ensureVisible(fieldContext, alignment: 0.2);
        }
        break;
      }
      context.showErrorSnackbar('يرجى تصحيح بيانات التسجيل');
      return;
    }

    await widget.onSubmit(
      RegisterModel(
        workshopName: _workshopNameController.text.trim(),
        phone: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        address: _addressController.text.trim(),
        password: _passwordController.text,
        passwordConfirmation: _confirmPasswordController.text,
      ),
    );
  }
}
