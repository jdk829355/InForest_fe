import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; 
import 'package:flutter_riverpod/flutter_riverpod.dart';
// [추가] 웹 크롤링 패키지
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;

import 'package:inforest/app/data/generated/forest_service.pb.dart';
import 'package:inforest/app/providers/repository_providers.dart';
import 'package:inforest/app/core/utils/themes.dart';

class NewForestDialog extends ConsumerStatefulWidget {
  const NewForestDialog({super.key});

  @override
  ConsumerState<NewForestDialog> createState() => _NewForestDialogState();
}

class _NewForestDialogState extends ConsumerState<NewForestDialog> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _rootNameController = TextEditingController();

  // 로딩 상태 변수
  bool _isLoading = false;
  bool _isFetchingTitle = false; // [추가] 제목 가져오기 로딩 상태

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _urlController.dispose();
    _rootNameController.dispose();
    super.dispose();
  }

  // [추가] 웹 페이지 제목 가져오기 로직
  Future<void> _fetchWebPageTitle() async {
    String url = _urlController.text.trim();
    if (url.isEmpty) return;

    // URL 보정
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'https://$url';
    }

    setState(() {
      _isFetchingTitle = true;
    });

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final document = html_parser.parse(response.body);
        String? title = document.querySelector('title')?.text.trim();

        if (title != null && title.isNotEmpty && mounted) {
          _rootNameController.text = title; // 루트 트리 제목 필드에 설정
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('페이지 제목을 찾을 수 없습니다.')),
            );
          }
        }
      }
    } catch (e) {
      debugPrint("Title fetch error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('URL에 접속할 수 없습니다.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isFetchingTitle = false;
        });
      }
    }
  }

  Future<String> createForest(String name, String description, String rootName, String rootUrl) async {
    print("Forest 생성 요청: $name / $description / $rootName / $rootUrl");
    final Forest forest = await ref.read(forestRepositoryProvider).createForest(name, description, rootName, rootUrl); 
    return forest.id;
  }

  void _onSubmit() async {
    if (_nameController.text.isEmpty || _urlController.text.isEmpty || _rootNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('포레스트 이름, 루트 트리 URL 및 제목은 필수 입력 사항입니다.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final String newForestId = await createForest(
        _nameController.text,
        _descController.text,
        _rootNameController.text,
        _urlController.text,
      );

      if (mounted) {
        context.pop(newForestId); 
      }
    } catch (e) {
      debugPrint("생성 실패: $e");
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
              controller: _nameController,
              hintText: '예: React 학습, Python 심화 등',
            ),
            
            const SizedBox(height: 16),
            
            const _Label('포레스트 설명'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _descController,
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
              controller: _urlController,
              hintText: 'https://example.com',
            ),
            const SizedBox(height: 8),
            
            // [수정] URL 정보 및 제목 가져오기 버튼 Row
            Row(
              children: [
                Icon(CupertinoIcons.info, size: 14, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '포레스트의 시작점이 될 웹 페이지의 URL을 입력하세요',
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                ),
                // [추가] 제목 자동완성 버튼
                InkWell(
                  onTap: (_isFetchingTitle || _isLoading) ? null : _fetchWebPageTitle,
                  borderRadius: BorderRadius.circular(4),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_isFetchingTitle)
                          const SizedBox(
                            width: 10, 
                            height: 10, 
                            child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.darkGreen)
                          )
                        else
                          const Icon(Icons.auto_fix_high, size: 14, color: AppColors.darkGreen),
                        const SizedBox(width: 4),
                        const Text(
                          "제목 가져오기",
                          style: TextStyle(
                            fontSize: 12, 
                            fontWeight: FontWeight.bold, 
                            color: AppColors.darkGreen
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            const _Label('루트 트리 제목'),
            const SizedBox(height: 8),
            _StyledTextField(
              controller: _rootNameController,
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
                  onPressed: () => context.pop(),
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
                  onPressed: _isLoading ? null : _onSubmit,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    backgroundColor: AppColors.darkGreen,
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

// ... Helper Components (기존과 동일) ...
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