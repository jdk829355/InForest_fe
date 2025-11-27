import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// [추가] 웹 크롤링을 위한 패키지 임포트
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;

import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/data/generated/forest_service.pb.dart';
import 'package:inforest/app/providers/repository_providers.dart';

class NewTreeDialog extends ConsumerStatefulWidget {
  final String parentId;
  final String? initialUrl; // [추가] 초기 URL 파라미터

  const NewTreeDialog({
    super.key,
    required this.parentId,
    this.initialUrl, // [추가]
  });

  @override
  ConsumerState<NewTreeDialog> createState() => _NewTreeDialogState();
}

class _NewTreeDialogState extends ConsumerState<NewTreeDialog> {
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  bool _isLoading = false;
  bool _isFetchingTitle = false;

  @override
  void initState() {
    super.initState();
    // [추가] 초기 URL이 있다면 컨트롤러에 설정
    if (widget.initialUrl != null && widget.initialUrl!.isNotEmpty) {
      _urlController.text = widget.initialUrl!;
    }
  }

  @override
  void dispose() {
    _urlController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  // [추가] 웹 페이지 제목 가져오기 로직
  Future<void> _fetchWebPageTitle() async {
    String url = _urlController.text.trim();
    if (url.isEmpty) return;

    // URL 보정 (http/https가 없으면 붙여줌)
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
        // <title> 태그 내용 추출
        String? title = document.querySelector('title')?.text.trim();

        if (title != null && title.isNotEmpty && mounted) {
          _nameController.text = title;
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

  Future<Tree?> createTree(String name, String url, String parentId) async {
    final res = await ref.read(forestRepositoryProvider).createTree(name, url, parentId);
    return res.tree;
  }

  Future<Tree?> _onSubmit() async {
    if (_urlController.text.isEmpty || _nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('모든 필드를 입력해주세요.')),
      );
      return null;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final newTree = await createTree(
        _nameController.text,
        _urlController.text,
        widget.parentId,
      );

      if (mounted) {
        context.pop(newTree);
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
            // 1. 헤더
            Row(
              children: [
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

            // 2. 설명
            Text(
              '새로운 포레스트의 루트 트리를 생성합니다.',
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
              enabled: !_isLoading,
            ),
            const SizedBox(height: 8),
            
            // [수정] URL 정보 및 자동완성 버튼 Row
            Row(
              children: [
                Icon(CupertinoIcons.info_circle, size: 14, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '웹 페이지 URL을 입력하세요',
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
              '이름을 입력하세요.',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),

            const SizedBox(height: 40),

            // 5. 하단 버튼
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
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
                
                Container(
                  constraints: const BoxConstraints(minWidth: 80),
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

// ... Helper Components (기존과 동일) ...
class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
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
        decoration: null,
        style: TextStyle(
          fontSize: 14, 
          color: enabled ? Colors.black87 : Colors.grey[600]
        ),
        cursorColor: AppColors.darkGreen,
      ),
    );
  }
}