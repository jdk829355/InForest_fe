import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:inforest/app/core/services/auth_service.dart';
import 'package:inforest/app/core/services/forest_service.dart';

// 1. Supabase 클라이언트 Provider
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  // main.dart에서 이미 초기화되었다고 가정
  return Supabase.instance.client;
});

// 2. AuthService Provider
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.watch(supabaseClientProvider));
});

// 3. ForestService Provider (싱글톤으로 관리)
final forestServiceProvider = Provider<ForestService>((ref) {
  final service = ForestService();
  // Provider가 더 이상 사용되지 않으면(파기되면) 채널 종료
  ref.onDispose(() => service.shutdown());
  return service;
});

// 4. 인증 상태 Stream Provider (UI나 go_router에서 감시할 대상)
final authStateProvider = StreamProvider((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});