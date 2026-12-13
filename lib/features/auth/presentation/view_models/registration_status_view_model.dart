import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'registration_status_state.dart';

export 'registration_status_state.dart';

/// Coordinates the presentation logic for the registration status screen.
class RegistrationStatusViewModel extends Notifier<RegistrationStatusState> {
  bool _active = true;

  @override
  RegistrationStatusState build() {
    _active = true;
    ref.onDispose(() => _active = false);
    return const RegistrationStatusState();
  }

  /// Sets the displayed status explicitly.
  void setStatus(RegistrationStatusType status) {
    state = state.copyWith(status: status);
  }

  /// Toggles between [RegistrationStatusType.pending] and [RegistrationStatusType.rejected].
  void toggleStatus() {
    final nextStatus = state.status == RegistrationStatusType.pending
        ? RegistrationStatusType.rejected
        : RegistrationStatusType.pending;
    state = state.copyWith(status: nextStatus);
  }

  /// Handles user request to contact engineering / business support.
  Future<void> contactSupport() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true);
    // [TECH-DEBT]: Integrate with URL launcher or messaging service.
    await Future.delayed(const Duration(milliseconds: 300));
    if (!_active) return;
    state = state.copyWith(isLoading: false);
  }

  /// Handles user request to log out from the status gate.
  Future<void> logout() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true);
    // [TECH-DEBT]: Clear session tokens from local storage.
    await Future.delayed(const Duration(milliseconds: 400));
    if (!_active) return;
    state = state.copyWith(isLoading: false);
  }
}
