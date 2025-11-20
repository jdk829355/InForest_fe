import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 요청하신 임포트 경로
import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/routing/app_router.dart';
import 'package:inforest/app/routing/app_routes.dart';
import 'auth_controller.dart';

class LoginView extends ConsumerWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 화면 크기에 따라 반응형으로 처리할 수 있으나, 
    // 제시된 이미지가 데스크탑/웹 뷰이므로 Row 구조를 기본으로 작성합니다.
    final authState = ref.watch(authControllerProvider);
    final loginState = ref.watch(loginStateProvider);
    final router = ref.watch(routerProvider);


    ref.listen<AsyncValue<void>>(authControllerProvider, (previous, next) {
      // 에러가 발생했고, 로딩 중이 아닐 때
      if (next.hasError && !next.isLoading) {
        final errStr = next.error.toString().split('(')[1].split(')')[0];
        String msg = '알 수 없는 오류가 발생했습니다.';
        if (errStr.contains('400')) {
          msg = '잘못된 요청입니다. 입력한 정보를 확인해주세요.';
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('로그인 실패: $msg')),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.sidebarBg,
      body: Row(
        children: [
          // [좌측 영역] 브랜딩 및 기능 소개 (약 40% 너비)
          Expanded(
            flex: 4,
            child: Container(
              color: AppColors.darkGreen,
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 로고
                  const _LeftLogo(),
                  const Spacer(flex: 2),
                  
                  // 메인 텍스트
                  const Center(
                    child: Text(
                      "웹 지식을 구조화하는 새로운 방법",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Text(
                      "탐색한 정보를 트리로 연결하고, 포레스트로 성장시켜 체계적인 지식\n체계를 만들어보세요.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                  ),
                  
                  const Spacer(flex: 1),
                  
                  // 기능 소개 그리드 (2x2)
                  const Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _FeatureCard(
                              icon: CupertinoIcons.tree,
                              title: "트리 구조",
                              description: "정보를 계층적으로 연결",
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: _FeatureCard(
                              icon: CupertinoIcons.pencil_outline,
                              title: "메모 작성",
                              description: "생각을 자유롭게 기록",
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _FeatureCard(
                              icon: CupertinoIcons.sparkles,
                              title: "AI 요약",
                              description: "자동으로 핵심 파악",
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: _FeatureCard(
                              icon: CupertinoIcons.doc_text,
                              title: "문서 생성",
                              description: "하나의 마크다운으로",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(flex: 3),
                ],
              ),
            ),
          ),

          // [우측 영역] 로그인 폼 (약 60% 너비)
          Expanded(
            flex: 6,
            child: Container(
              color: AppColors.sidebarBg,
              child: Center(
                child: Container(
                  width: 420, // 카드 고정 너비
                  padding: const EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    color: AppColors.background, // White
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        "로그인",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "다시 만나서 반갑습니다",
                        style: TextStyle(
                          fontSize: 14,
                          color: CupertinoColors.systemGrey,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // 이메일 입력
                      const _LabelText("이메일"),
                      const SizedBox(height: 8),
                      const _CustomTextField(
                        placeholder: "name@example.com",
                        prefixIcon: CupertinoIcons.mail,
                        field: 'email',
                      ),
                      const SizedBox(height: 20),

                      // 비밀번호 입력
                      const _LabelText("비밀번호"),
                      const SizedBox(height: 8),
                      const _CustomTextField(
                        placeholder: "••••••••",
                        prefixIcon: CupertinoIcons.lock,
                        obscureText: true,
                        field: 'password',
                      ),
                      
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () {},
                          child: const Text(
                            "비밀번호를 잊으셨나요?",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.darkGreen,
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // 로그인 버튼
                      SizedBox(
                        width: double.infinity,
                        child: CupertinoButton(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          color: AppColors.darkGreen,
                          borderRadius: BorderRadius.circular(6),
                          onPressed: authState.isLoading? null : () async {
                            await ref.read(authControllerProvider.notifier).signIn(
                              loginState.email, 
                              loginState.password
                            );
                            router.go(AppRoutes.home);
                          },
                          child: authState.isLoading
                              ? const CupertinoActivityIndicator()
                              : const Text(
                                  "로그인",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                    color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                      
                      // 구분선 (또는)
                      Row(
                        children: [
                          Expanded(child: Container(height: 1, color: AppColors.lineGray)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              "또는",
                              style: TextStyle(
                                fontSize: 14, 
                                color: Colors.grey[500],
                              ),
                            ),
                          ),
                          Expanded(child: Container(height: 1, color: AppColors.lineGray)),
                        ],
                      ),
                      
                      const SizedBox(height: 24),

                      // 소셜 로그인 버튼들
                      const _SocialButton(
                        label: "Google로 계속하기",
                        iconData: Icons.g_mobiledata, // 구글 아이콘 대체
                      ),
                      const SizedBox(height: 12),
                      const _SocialButton(
                        label: "GitHub로 계속하기",
                        iconData: Icons.code, // 깃허브 아이콘 대체
                      ),

                      const SizedBox(height: 32),
                      
                      // 회원가입 링크
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "계정이 없으신가요?",
                            style: TextStyle(color: Colors.grey[600], fontSize: 14),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              // 회원가입 이동
                            },
                            child: const Text(
                              "회원가입",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkGreen,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------------
// Private Helper Widgets (UI Components)
// ------------------------------------------------------------------------

class _LeftLogo extends StatelessWidget {
  const _LeftLogo();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        children: [
           Icon(
             CupertinoIcons.tree, 
             size: 60, 
             color: Colors.white,
           ),
           SizedBox(height: 10),
           Text(
             "InForest",
             style: TextStyle(
               fontFamily: 'SanFranciscoDisplay',
               fontSize: 28,
               fontWeight: FontWeight.bold,
               color: Colors.white,
               decoration: TextDecoration.none,
             ),
           )
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        // 좌측 패널의 옅은 반투명 박스 배경
        color: Colors.white.withOpacity(0.15), 
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFFFFF176), size: 20), // 아이콘: 옅은 노랑/라임 계열
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _LabelText extends StatelessWidget {
  final String text;
  const _LabelText(this.text);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF424242),
        ),
      ),
    );
  }
}

class _CustomTextField extends ConsumerWidget {
  final String placeholder;
  final IconData prefixIcon;
  final bool obscureText;
  final String field;

  const _CustomTextField({
    required this.placeholder,
    required this.prefixIcon,
    this.obscureText = false,
    this.field = '',
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loginState = ref.watch(loginStateProvider);

    return SizedBox(
      height: 48,
      child: CupertinoTextField(
        onChanged: (value) {
          if (field == 'email') {
            ref.read(loginStateProvider.notifier).setEmail(value);
          } else if (field == 'password') {
            ref.read(loginStateProvider.notifier).setPassword(value);
          }
        },
        obscureText: obscureText,
        placeholder: placeholder,
        placeholderStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        prefix: Padding(
          padding: const EdgeInsets.only(left: 12, right: 4),
          child: Icon(prefixIcon, size: 18, color: Colors.grey[600]),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5), // 입력창 배경 회색
          border: Border.all(color: AppColors.lineGray), // 테두리
          borderRadius: BorderRadius.circular(6),
        ),
        style: const TextStyle(fontSize: 14, color: Colors.black),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final IconData iconData;

  const _SocialButton({required this.label, required this.iconData});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lineGray),
        borderRadius: BorderRadius.circular(6),
        color: Colors.white,
      ),
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () {},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(iconData, color: Colors.black87, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}