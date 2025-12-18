part of 'registration_cubit.dart';

@immutable
sealed class RegistrationState {}

final class RegistrationInitial extends RegistrationState {}

final class RegistrationLoading extends RegistrationState {}

final class RegistrationSuccess extends RegistrationState {
  final String userEmail;
  RegistrationSuccess({required this.userEmail});
}

final class RegistrationError extends RegistrationState {
  final String? message;
  final String? emailError;
  final String? passwordError;

  RegistrationError({this.message, this.emailError, this.passwordError});
}
