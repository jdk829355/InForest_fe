import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inforest/app/providers/repository_providers.dart';

/// 로그인, 회원가입 등의 비동기 작업 상태(로딩/에러/성공)를 관리하는 Provider
final authControllerProvider = AsyncNotifierProvider<AuthController, void>(() {
  return AuthController();
});


class AuthController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    // 초기 상태는 아무것도 하지 않음 (Idle)
    return null;
  }

  /// 이메일/비밀번호 로그인
  Future<void> signIn(String email, String password) async {
    // 1. 로딩 상태로 변경 (UI에서 스피너가 돌기 시작함)
    state = const AsyncLoading();

    // 2. 비동기 작업 실행 및 에러 핸들링 자동화
    // AsyncValue.guard는 try-catch 블록과 동일한 역할을 하며,
    // 성공 시 AsyncData, 실패 시 AsyncError로 state를 자동 업데이트합니다.
    state = await AsyncValue.guard(() async {
      final authRepository = ref.read(authRepositoryProvider);
      await authRepository.signIn(email, password);
    });
  }

  /// 로그아웃
  Future<void> signOut() async {
    state = const AsyncLoading();
    
    state = await AsyncValue.guard(() async {
      final authRepository = ref.read(authRepositoryProvider);
      await authRepository.signOut();
    });
  }
}


class LoginState {
  final String email;
  final String password;

  LoginState({this.email = '', this.password = ''});

  LoginState copyWith({String? email, String? password}) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}

class LoginStateNotifier extends Notifier<LoginState> {
  @override
  LoginState build() {
    return LoginState();
  }

  void setEmail(String email) {
    state = state.copyWith(email: email);
  }

  void setPassword(String password) {
    state = state.copyWith(password: password);
  }
}

final loginStateProvider = NotifierProvider<LoginStateNotifier, LoginState>(() {
  return LoginStateNotifier();
});