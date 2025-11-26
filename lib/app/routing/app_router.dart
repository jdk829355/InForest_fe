import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inforest/app/core/widgets/main_layout.dart';

// 파일 경로에 맞게 수정해주세요
import 'package:inforest/app/features/auth/login_view.dart'; 
import 'package:inforest/app/features/onboarding/onboarding_view.dart';
import 'package:inforest/app/features/tree_detail/tree_detail_view.dart';
import 'package:inforest/app/providers/core_providers.dart';
import '../features/home/home_view.dart';
import 'app_routes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  // StreamProvider의 상태를 감시
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: AppRoutes.onboarding,
    redirect: (context, state) {
      // 1. 로딩 중이거나 에러가 있으면 대기
      if (authState.isLoading || authState.hasError) return null;

      // [수정 1] 이벤트(Event)가 아니라 세션(Session) 존재 여부로 판단해야 정확합니다.
      // .valueOrNull을 사용하여 현재 스냅샷의 데이터를 안전하게 가져옵니다.
      final session = authState.value?.session;
      final isLoggedIn = session != null;

      final isOnboarding = state.matchedLocation == AppRoutes.onboarding;
      final isLoggingIn = state.matchedLocation == AppRoutes.login;
  

      // 2. 로그인이 안 된 상태일 때
      if (!isLoggedIn) {
        // [수정 2] 온보딩이나 로그인 페이지에 있다면 리다이렉트 하지 않음 (머무르게 함)
        if (isOnboarding || isLoggingIn) return null;
        
        // 그 외의 페이지(홈 등)로 가려 하면 -> 로그인 페이지로 보냄
        // (만약 온보딩을 안 본 유저를 체크하려면 여기에 SharedPreferences 로직 추가)
        return AppRoutes.login;
      }

      // 3. 로그인이 된 상태일 때
      if (isLoggedIn) {
        // 로그인 페이지나 온보딩 페이지에 있다면 -> 홈으로 보냄
        if (isLoggingIn || isOnboarding) {
          return AppRoutes.forestDetail.replaceFirst(':forestId',':'); // 기본 포레스트 ID로 변경
        }
      }

      // 그 외에는 원래 가려던 곳으로 이동 허용
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingView(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginView(), // LoginView 임포트 필요
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainLayout(child: child);
        },
        routes: [
          GoRoute(path: AppRoutes.forestDetail,
            builder: (context, state) {
              final forestId = state.pathParameters['forestId']!;
              return HomeView(initialForestId: forestId); // HomeView에 forestId 전달
            },
          ),
          GoRoute(path: AppRoutes.treeDetail,
            pageBuilder: (context, state) {
              final treeId = state.pathParameters['treeId']!;
              final treeName = state.uri.queryParameters['treeName'] ?? '';
              final treeUrl = state.uri.queryParameters['treeUrl'] ?? '';
              final whenPop = state.extra != null && (state.extra as Map).containsKey('whenPop')
                  ? (state.extra as Map)['whenPop'] as Function
                  : null;
              return NoTransitionPage<void>(
                key: state.pageKey,
                child: TreeDetailView(treeId: treeId, treeName: treeName, treeUrl: treeUrl, whenPop: whenPop),
                ); // HomeView에 treeId 전달
            },
          ),
        ]
      ),
    ],
  );
});