import 'package:equatable/equatable.dart';

class ResetPasswordState extends Equatable {
  final bool loading;
  final bool success;
  final String message;

  const ResetPasswordState({
    this.loading = false,
    this.success = false,
    this.message = "",
  });

  ResetPasswordState copyWith({
    bool? loading,
    bool? success,
    String? message,
  }) {
    return ResetPasswordState(
      loading: loading ?? this.loading,
      success: success ?? this.success,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [loading, success, message];
}
