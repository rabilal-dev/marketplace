import '../../models/auth_models.dart';
import 'auth_service_interface.dart';

class MockAuthService implements AuthService {
  // Endpoint: POST /api/auth/login
  @override
  Future<AuthResponse> login(LoginRequest request) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (request.email == 'emma.watson@gmail.com' && request.password == 'password123') {
      return AuthResponse(
        success: true,
        message: 'Login successful',
        token: 'mock_token_123',
      );
    } else {
      return AuthResponse(
        success: false,
        message: 'Invalid email or password',
      );
    }
  }

  // Endpoint: POST /api/auth/signup
  @override
  Future<AuthResponse> signup(SignupRequest request) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return AuthResponse(
      success: true,
      message: 'Account created successfully',
      token: 'mock_token_456',
    );
  }
}
