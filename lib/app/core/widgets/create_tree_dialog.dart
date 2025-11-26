import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// 기존 테마 파일 임포트
import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/data/generated/forest_service.pb.dart';
import 'package:inforest/app/providers/repository_providers.dart';

class NewTreeDialog extends ConsumerStatefulWidget {
  final String parentId; // 부모 트리의 ID를 받음

  const NewTreeDialog({
    super.key,
    required this.parentId,
  });

  @override
  ConsumerState<NewTreeDialog> createState() => _NewTreeDialogState();
}

class _NewTreeDialogState extends ConsumerState<NewTreeDialog> {
  // 입력값 제어 컨트롤러
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  // 로딩 상태 변수
  bool _isLoading = false;

  @override
  void dispose() {
    _urlController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<Tree?> createTree(String name, String url, String parentId) async {
    final res = await ref.read(forestRepositoryProvider).createTree(name, url, parentId);
    return res.tree; // Assuming the response has a 'tree' field
  }

  // '추가' 버튼 클릭 시 실행
  Future<Tree?> _onSubmit() async {
    // 1. 유효성 검사
    if (_urlController.text.isEmpty || _nameController.text.isEmpty) {
      // 간단한 스낵바 또는 경고 처리 (여기서는 생략)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('모든 필드를 입력해주세요.')),
      );
      return null;
    }

    // 2. 로딩 상태 시작 (UI 업데이트)
    setState(() {
      _isLoading = true;
    });

    try {
      // 3. createTree 호출 (비동기 대기)
      // 다이얼로그를 닫지 않고 기다립니다.
      final newTree = await createTree(
        _nameController.text,
        _urlController.text,
        widget.parentId,
      );

      // 4. 성공 시 다이얼로그 닫기
      if (mounted) {
        context.pop(newTree); // true를 반환하여 갱신 트리거 가능
      }
    } catch (e) {
      debugPrint("생성 실패: $e");
      // 에러 발생 시 로딩 상태 해제
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(24),
      child: Container(
        width: 520, // 데스크탑 앱 디자인에 맞춘 너비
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
            // 1. 헤더 (타이틀 + 닫기 버튼)
            Row(
              children: [
                 // 이미지에는 아이콘 없이 텍스트만 있지만, 통일성을 위해 필요하다면 추가 가능
                 // 여기서는 이미지 디자인대로 텍스트 강조
                const Text(
                  '트리 추가',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: _isLoading ? null : () => context.pop(),
                  icon: const Icon(Icons.close, color: Colors.grey),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  splashRadius: 20,
                ),
              ],
            ),
            const SizedBox(height: 8),

            // 2. 설명 텍스트 (이미지의 텍스트 그대로 적용)
            Text(
              '새로운 포레스트의 루트 트리를 생성합니다.', // *참고: 하위 트리 추가 상황이면 텍스트 변경 고려
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 32),

            // 3. URL 입력 필드
            const _Label('URL'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _urlController,
              hintText: 'https://example.com',
              enabled: !_isLoading, // 로딩 중 비활성화
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(CupertinoIcons.info_circle, size: 14, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  '웹 페이지에서 URL을 복사한 후 여기에 붙여넣으세요 (Ctrl+V)',
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 4. 제목 입력 필드
            const _Label('제목'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _nameController,
              hintText: '웹 페이지 제목',
              enabled: !_isLoading,
            ),
            const SizedBox(height: 6),
            Text(
              'URL을 입력하면 자동으로 채워집니다', // (기능 구현은 별도 필요)
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),

            const SizedBox(height: 40),

            // 5. 하단 버튼 (취소 / 추가)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // 취소 버튼
                TextButton(
                  onPressed: _isLoading ? null : () => context.pop(),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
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
                
                // 추가 버튼 (로딩 상태 적용)
                Container(
                  constraints: const BoxConstraints(minWidth: 80), // 로딩 시 크기 유지
                  child: TextButton(
                    onPressed: _isLoading ? null : _onSubmit,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                      backgroundColor: AppColors.darkGreen,
                      disabledBackgroundColor: AppColors.darkGreen.withOpacity(0.7),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            '추가',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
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
// Helper Components (스타일 재사용)
// ------------------------------------------------------------------------

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14, // 이미지의 라벨이 약간 큼
        fontWeight: FontWeight.w700,
        color: Colors.black87,
      ),
    );
  }
}

class _StyledTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool enabled;

  const _StyledTextField({
    required this.hintText,
    this.controller,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: enabled ? Colors.white : Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.lineGray),
      ),
      child: CupertinoTextField(
        controller: controller,
        enabled: enabled,
        placeholder: hintText,
        placeholderStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: null, // Container에서 border 처리
        style: TextStyle(
          fontSize: 14, 
          color: enabled ? Colors.black87 : Colors.grey[600]
        ),
        cursorColor: AppColors.darkGreen,
      ),
    );
  }
}