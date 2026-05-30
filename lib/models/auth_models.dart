class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});
}

class SignupRequest {
  final String name;
  final String email;
  final String phone;
  final String password;

  SignupRequest({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });
}

class AuthResponse {
  final bool success;
  final String message;
  final String? token;

  AuthResponse({required this.success, required this.message, this.token});
}
