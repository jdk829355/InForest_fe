import 'package:inforest/app/core/services/auth_service.dart';

class AuthRepository {
  final AuthService _authService;
  AuthRepository(this._authService);
  
  Future<void> signIn(String email, String password) async {
    try {
      await _authService.signIn(email, password);
    } catch (e) {
      print("Auth Error: $e");
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

}