import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/providers/repository_providers.dart';

class ModifyForestDialog extends ConsumerStatefulWidget {
  final String forestId;
  final String currentName;
  final String currentDescription;

  const ModifyForestDialog({
    super.key,
    required this.forestId,
    required this.currentName,
    required this.currentDescription,
  });

  @override
  ConsumerState<ModifyForestDialog> createState() => _ModifyForestDialogState();
}

class _ModifyForestDialogState extends ConsumerState<ModifyForestDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
    _descController = TextEditingController(text: widget.currentDescription);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  // [수정] 안전하게 다이얼로그를 닫는 헬퍼 함수
  void _handleClose([dynamic result]) {
    // 현재 프레임 실행 중 충돌을 방지하기 위해 microtask로 스케줄링
    Future.microtask(() {
      if (mounted && Navigator.canPop(context)) {
        Navigator.of(context).pop(result);
      }
    });
  }

  Future<void> updateForest(String id, String name, String description) async {
    await ref.read(forestRepositoryProvider).updateForest(id, name, description);
    debugPrint("Modify Forest Request -> ID: $id, Name: $name, Desc: $description");
    // API 지연 시뮬레이션 (필요 없으면 제거)
    // await Future.delayed(const Duration(milliseconds: 800));
  }

  Future<void> _onSubmit() async {
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('포레스트 이름은 비워둘 수 없습니다.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await updateForest(
        widget.forestId,
        _nameController.text,
        _descController.text,
      );

      if (mounted) {
        // 성공 시 true를 반환하며 안전하게 닫기
        _handleClose(true);
      }
    } catch (e) {
      debugPrint("수정 실패: $e");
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
                    Icons.edit,
                    color: AppColors.darkGreen,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  '포레스트 수정',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const Spacer(),
                IconButton(
                  // [적용] 안전한 닫기 함수 호출
                  onPressed: _isLoading ? null : () => _handleClose(),
                  icon: const Icon(Icons.close, color: Colors.grey),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  splashRadius: 20,
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            Text(
              '포레스트의 이름이나 설명을 변경합니다.',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),

            // --- 이름 입력 ---
            const _Label('포레스트 이름'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _nameController,
              hintText: '예: React 학습, Python 심화 등',
              enabled: !_isLoading,
            ),
            
            const SizedBox(height: 16),
            
            // --- 설명 입력 ---
            const _Label('포레스트 설명'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _descController,
              hintText: '이 포레스트의 목적과 주제를 간단히 설명해주세요',
              maxLines: 3,
              enabled: !_isLoading,
            ),

            const SizedBox(height: 32),

            // --- 하단 버튼 ---
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  // [적용] 안전한 닫기 함수 호출
                  onPressed: _isLoading ? null : () => _handleClose(),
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
                
                // 수정 완료 버튼
                TextButton(
                  onPressed: _isLoading ? null : _onSubmit,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                      )
                    : const Text(
                        '수정 완료',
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

// _Label, _StyledTextField 등 Helper Widget은 그대로 유지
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
  final TextEditingController? controller;
  final bool enabled;

  const _StyledTextField({
    required this.hintText,
    this.maxLines = 1,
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
        maxLines: maxLines,
        decoration: null,
        style: TextStyle(fontSize: 14, color: enabled ? Colors.black87 : Colors.grey[600]),
        cursorColor: AppColors.darkGreen,
      ),
    );
  }
}