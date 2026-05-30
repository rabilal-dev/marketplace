import '../../models/auth_models.dart';

abstract class AuthService {
  Future<AuthResponse> login(LoginRequest request);
  Future<AuthResponse> signup(SignupRequest request);
}
