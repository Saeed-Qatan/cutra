import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';
import '../data/services/auth_services.dart';
import '../presentation/splash/view_models/splash_view_model.dart';
import '../presentation/view_models/auth_view_model.dart';
import '../presentation/view_models/otp_verification_state.dart';
import '../presentation/view_models/otp_verification_view_model.dart';
import '../presentation/view_models/password_recovery_view_model.dart';
import '../presentation/view_models/registration_status_view_model.dart';

/// Provides the remote authentication service used by the auth feature.
final authServicesProvider = Provider<AuthServices>(
  (ref) => AuthServices(ref.watch(apiClientProvider)),
);

/// Compatibility aliases for the existing authentication service providers.
final loginServiceProvider = authServicesProvider;
final registerServiceProvider = authServicesProvider;

/// Provides transient login form state.
final loginViewModelProvider =
    NotifierProvider.autoDispose<LoginViewModel, LoginState>(
      LoginViewModel.new,
    );

/// Provides transient registration form state.
final registerViewModelProvider =
    NotifierProvider.autoDispose<RegisterViewModel, RegisterState>(
      RegisterViewModel.new,
    );

/// Provides the password recovery workflow state.
final passwordRecoveryViewModelProvider =
    NotifierProvider.autoDispose<
      PasswordRecoveryViewModel,
      PasswordRecoveryState
    >(PasswordRecoveryViewModel.new);

/// Provides the OTP verification workflow state.
final otpVerificationNotifierProvider =
    NotifierProvider.autoDispose<
      OtpVerificationViewModel,
      OtpVerificationState
    >(OtpVerificationViewModel.new);

/// Backward-compatible alias for the legacy OTP provider name.
@Deprecated('Use otpVerificationNotifierProvider instead')
final otpVerificationViewModelProvider = otpVerificationNotifierProvider;

/// Provides the registration verification status workflow state.
final registrationStatusNotifierProvider =
    NotifierProvider.autoDispose<
      RegistrationStatusViewModel,
      RegistrationStatusState
    >(RegistrationStatusViewModel.new);

/// Provides the application splash timer state.
final splashViewModelProvider = NotifierProvider<SplashViewModel, bool>(
  SplashViewModel.new,
);
