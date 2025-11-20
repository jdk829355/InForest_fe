import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _client;
  AuthService(this._client);

  // Supabase 클라이언트 자체를 노출
  SupabaseClient get client => _client;

  // 인증 상태 변경 스트림
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  // 현재 사용자 정보
  User? get currentUser => _client.auth.currentUser;

  // 현재 세션 (gRPC 토큰 발급에 사용)
  Session? get currentSession => _client.auth.currentSession;

  Future<void> signIn(String email, String password) async {
    await _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }
}