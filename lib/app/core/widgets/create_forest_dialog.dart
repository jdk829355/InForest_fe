import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // GoRouter 임포트
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 필요 시 Provider 사용
import 'package:inforest/app/data/generated/forest_service.pb.dart';
import 'package:inforest/app/providers/repository_providers.dart';

import 'package:inforest/app/core/utils/themes.dart';

class NewForestDialog extends ConsumerStatefulWidget {
  const NewForestDialog({super.key});

  @override
  ConsumerState<NewForestDialog> createState() => _NewForestDialogState();
}

class _NewForestDialogState extends ConsumerState<NewForestDialog> {
  // 1. 입력값을 제어하기 위한 컨트롤러 정의
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _rootNameController = TextEditingController();

  @override
  void dispose() {
    // 메모리 누수 방지를 위해 컨트롤러 해제
    _nameController.dispose();
    _descController.dispose();
    _urlController.dispose();
    _rootNameController.dispose();
    super.dispose();
  }

  // 2. 실제 비즈니스 로직을 수행할 함수 (Repository 등을 통해 호출된다고 가정)
  Future<String> createForest(String name, String description, String rootName, String rootUrl) async {
    // TODO: 여기에 실제 API 호출 또는 Provider 로직 작성
    // 예: ref.read(forestRepositoryProvider).createForest(...);
    print("Forest 생성 요청: $name / $description / $rootName / $rootUrl");
    final Forest forest = await ref.read(forestRepositoryProvider).createForest(name, description, rootName, rootUrl); 
    return forest.id;
  }

  void _onSubmit() async {
    // 유효성 검사 (간단 예시)
    if (_nameController.text.isEmpty || _urlController.text.isEmpty || _rootNameController.text.isEmpty) {
      // 에러 처리 또는 스낵바 표시
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('포레스트 이름, 루트 트리 URL 및 제목은 필수 입력 사항입니다.')),
      );
      return;
    }

    // 함수 호출
    final String newForestId = await createForest(
      _nameController.text,
      _descController.text,
      _rootNameController.text,
      _urlController.text,
    );

    // GoRouter를 사용하여 다이얼로그 닫기
    if (mounted) {
      context.pop(newForestId); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(24),
      child: Container(
        width: 520,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 헤더 ---
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.lightGreen,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    CupertinoIcons.tree,
                    color: AppColors.darkGreen,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  '새 포레스트 생성',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const Spacer(),
                IconButton(
                  // 닫기 버튼도 GoRouter 사용
                  onPressed: () => context.pop(), 
                  icon: const Icon(Icons.close, color: Colors.grey),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  splashRadius: 20,
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            Text(
              '새로운 지식 포레스트를 만들고 첫 번째 루트 트리를 추가하세요.',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),

            // --- 포레스트 정보 입력 ---
            const _Label('포레스트 이름'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _nameController, // 컨트롤러 연결
              hintText: '예: React 학습, Python 심화 등',
            ),
            
            const SizedBox(height: 16),
            
            const _Label('포레스트 설명'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _descController, // 컨트롤러 연결
              hintText: '이 포레스트의 목적과 주제를 간단히 설명해주세요 (선택사항)',
              maxLines: 3,
            ),

            const SizedBox(height: 24),

            // --- 구분선 ---
            Row(
              children: [
                Expanded(child: Container(height: 1, color: AppColors.lineGray)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '루트 트리 정보',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Expanded(child: Container(height: 1, color: AppColors.lineGray)),
              ],
            ),

            const SizedBox(height: 24),

            // --- 루트 트리 정보 입력 ---
            const _Label('루트 트리 URL'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _urlController, // 컨트롤러 연결
              hintText: 'https://example.com',
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(CupertinoIcons.info, size: 14, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  '포레스트의 시작점이 될 웹 페이지의 URL을 입력하세요',
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),

            const SizedBox(height: 16),

            const _Label('루트 트리 제목'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _rootNameController, // 컨트롤러 연결
              hintText: '웹 페이지 제목',
            ),
            const SizedBox(height: 6),
            Text(
              'URL을 입력하면 자동으로 채워집니다',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),

            const SizedBox(height: 32),

            // --- 하단 버튼 ---
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => context.pop(), // 취소 시 닫기
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: const BorderSide(color: AppColors.lineGray),
                    ),
                  ),
                  child: const Text(
                    '취소',
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                TextButton(
                  onPressed: _onSubmit, // 생성 로직 연결
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    backgroundColor: AppColors.darkGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    '포레스트 생성',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------------
// Helper Components
// ------------------------------------------------------------------------

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: Colors.black87,
      ),
    );
  }
}

class _StyledTextField extends StatelessWidget {
  final String hintText;
  final int maxLines;
  final TextEditingController? controller; // 컨트롤러 인자 추가

  const _StyledTextField({
    required this.hintText,
    this.maxLines = 1,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.lineGray),
      ),
      child: CupertinoTextField(
        controller: controller, // 연결
        placeholder: hintText,
        placeholderStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        maxLines: maxLines,
        decoration: null,
        style: const TextStyle(fontSize: 14, color: Colors.black87),
        cursorColor: AppColors.darkGreen,
      ),
    );
  }
}