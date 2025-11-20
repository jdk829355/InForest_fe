import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/routing/app_router.dart';
import 'package:inforest/app/routing/app_routes.dart';

// 2. 단일 Stateless Widget으로 통합된 UI
class OnboardingView extends ConsumerWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);

    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(
        primaryColor: AppColors.darkGreen,
        scaffoldBackgroundColor: AppColors.sidebarBg,
        textTheme: CupertinoTextThemeData(
          textStyle: TextStyle(fontFamily: 'SanFrancisco'),
        ),
      ),
      home: CupertinoPageScaffold(
        child: Center(
          child: Container(
            // 카드 위젯 너비 제약
            constraints: const BoxConstraints(maxWidth: 520),
            margin: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: CupertinoColors.systemGrey.withOpacity(0.15),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 64),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 1. 로고 아이콘
                  Container(
                    width: 100,
                    height: 100,
                    decoration: const BoxDecoration(
                      color: AppColors.lightGreen,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      CupertinoIcons.tree,
                      size: 52,
                      color: AppColors.darkGreen,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // 2. 환영 메시지
                  const Text(
                    'InForest에 오신 것을 환영합니다',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkGreen,
                      letterSpacing: -0.5,
                      decoration: TextDecoration.none,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),

                  // 3. 설명 텍스트
                  const Text(
                    '웹에서 탐색한 정보를 트리 구조로 체계적으로 관리하고, 포레스트로 연결하여 하나의 지식 체계를 만들어보세요.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      color: CupertinoColors.systemGrey,
                      decoration: TextDecoration.none,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 60),

                  // 4. 다음 버튼 (오른쪽 정렬 적용)
                  Align(
                    alignment: Alignment.centerRight, // 여기를 수정하여 오른쪽 정렬
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      color: AppColors.darkGreen,
                      borderRadius: BorderRadius.circular(8),
                      onPressed: () {
                        // 버튼 동작
                        router.go(AppRoutes.login);
                      },
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '다음',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            CupertinoIcons.chevron_right,
                            size: 14,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}