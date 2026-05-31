class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});
}

class SignupRequest {
  final String fullName;
  final String email;
  final String? phone;
  final String password;
  final String role;

  SignupRequest({
    required this.fullName,
    required this.email,
    this.phone,
    required this.password,
    required this.role,
  });
}

class AuthResponse {
  final bool success;
  final String message;
  final String? token;

  AuthResponse({required this.success, required this.message, this.token});
}
