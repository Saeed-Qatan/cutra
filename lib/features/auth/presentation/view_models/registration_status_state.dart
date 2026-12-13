/// Types of registration approval statuses.
enum RegistrationStatusType {
  /// The workshop application is received and pending admin review.
  pending,

  /// The workshop application was reviewed and could not be accepted.
  rejected,
}

/// Presentation state for the registration status verification screen.
class RegistrationStatusState {
  /// The active approval status being displayed.
  final RegistrationStatusType status;

  /// Whether a background operation (e.g., logout or contact dispatch) is executing.
  final bool isLoading;

  const RegistrationStatusState({
    this.status = RegistrationStatusType.pending,
    this.isLoading = false,
  });

  /// Returns a copy of this state with updated parameters.
  RegistrationStatusState copyWith({
    RegistrationStatusType? status,
    bool? isLoading,
  }) {
    return RegistrationStatusState(
      status: status ?? this.status,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RegistrationStatusState &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          isLoading == other.isLoading;

  @override
  int get hashCode => Object.hash(status, isLoading);
}
