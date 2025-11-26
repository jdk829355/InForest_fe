import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/quill_delta.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inforest/app/core/widgets/create_forest_dialog.dart';
import 'package:inforest/app/core/widgets/create_tree_dialog.dart';
import 'package:inforest/app/routing/app_routes.dart';
import 'package:intl/intl.dart';

// [추가] 마크다운 렌더링 패키지
import 'package:flutter_markdown/flutter_markdown.dart';

import 'package:inforest/app/data/generated/forest_service.pb.dart';
import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/providers/repository_providers.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:markdown_quill/markdown_quill.dart';
import 'package:markdown/markdown.dart' as md; 


// ------------------------------------------------------------------------
// 1. TreeDetailView (메인 셸)
// ------------------------------------------------------------------------
class TreeDetailView extends ConsumerWidget {
  final String treeId;
  final String treeName;
  final String treeUrl;
  final Function? whenPop;

  const TreeDetailView({
    super.key,
    required this.treeId,
    required this.treeName,
    required this.treeUrl,
    this.whenPop,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFullScreen = ref.watch(fullScreenProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 1. 상단 헤더 (전체 화면 시 숨김)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: isFullScreen ? 0 : 60,
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: _buildHeader(context, ref),
            ),
          ),

          // 2. 메인 콘텐츠 (좌: 웹뷰/요약, 우: 메모)
          Expanded(
            child: Row(
              children: [
                // 좌측: 웹페이지 or 요약 내용
                Expanded(
                  flex: 1,
                  child: WebPageView(
                    treeId: treeId, // [수정] treeId 전달
                    url: treeUrl,
                    onExitFullScreen: isFullScreen
                        ? () => ref.read(fullScreenProvider.notifier).state = false
                        : null,
                  ),
                ),

                // 중앙 구분선
                Container(width: 1, color: AppColors.lineGray),

                // 우측: 메모 작성
                Expanded(
                  flex: 1,
                  child: MemoEditorView(treeId: treeId, treeName: treeName),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WidgetRef ref) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.lineGray)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          TextButton.icon(
            onPressed: () {
              GoRouter.of(context).pop();
              if (whenPop != null) {
                whenPop!();
              }
            },
            icon: const Icon(Icons.arrow_back, size: 20, color: Colors.black87),
            label: const Text(
              "포레스트로 돌아가기",
              style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
            ),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              foregroundColor: Colors.grey[200],
            ),
          ),
          Container(
            height: 24,
            width: 1,
            color: AppColors.lineGray,
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                treeName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(CupertinoIcons.globe, size: 12, color: AppColors.darkGreen),
                  const SizedBox(width: 4),
                  Text(
                    treeUrl,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () {
              ref.read(fullScreenProvider.notifier).state = true;
            },
            icon: const Icon(Icons.fullscreen, color: Colors.black54),
            tooltip: "전체화면",
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------------
// 2. WebPageView (웹뷰 + 요약 보기 기능 통합)
// ------------------------------------------------------------------------
class WebPageView extends ConsumerStatefulWidget {
  final String treeId; // [추가] 요약 요청을 위해 필요
  final String url;
  final VoidCallback? onExitFullScreen;

  const WebPageView({
    super.key,
    required this.treeId,
    required this.url,
    this.onExitFullScreen,
  });

  @override
  ConsumerState<WebPageView> createState() => _WebPageViewState();
}

class _WebPageViewState extends ConsumerState<WebPageView> {
  late final WebViewController _controller;
  bool _isError = false;
  
  // [추가] 요약 보기 관련 상태
  bool _isSummaryMode = false;
  Stream<GetSummaryResponse>? _summaryStream;

  @override
  void initState() {
    super.initState();
    _initializeController();
  }

  void _initializeController() {
    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    final WebViewController controller = WebViewController.fromPlatformCreationParams(params);

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onWebResourceError: (WebResourceError error) {
            _loadErrorPage(error.description);
          },
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
        ),
      );

    if (controller.platform is WebKitWebViewController) {
      (controller.platform as WebKitWebViewController).setInspectable(true);
    }

    _controller = controller;
    _loadInitialUrl();
  }

  void _loadInitialUrl() {
    final uri = _getNormalizedUri(widget.url);
    if (uri != null) {
      _controller.loadRequest(uri);
    } else {
      _loadErrorPage("유효하지 않은 URL 형식입니다.");
    }
  }

  Uri? _getNormalizedUri(String urlString) {
    if (urlString.trim().isEmpty) return null;
    String finalUrl = urlString.trim();
    if (!finalUrl.startsWith('http://') && !finalUrl.startsWith('https://')) {
      finalUrl = 'https://$finalUrl';
    }
    return Uri.tryParse(finalUrl);
  }

  void _loadErrorPage(String errorMessage) {
    if (!mounted) return;
    setState(() {
      _isError = true;
    });
    // (기존 HTML 로드 코드 생략 - 필요시 유지)
  }

  // [추가] 요약 모드 토글 및 스트림 시작
  void _toggleSummaryMode() {
    setState(() {
      _isSummaryMode = !_isSummaryMode;
      
      // 요약 모드로 진입 시 스트림 연결
      if (_isSummaryMode) {
        _summaryStream = ref.read(forestRepositoryProvider).getSummary(widget.treeId);
      } else {
        _summaryStream = null;
      }
    });
  }

  void showNewTreeDialog(BuildContext context, String parentId) async {
    final newTree = await showDialog<Tree>(
      context: context,
      barrierDismissible: true,
      builder: (context) => NewTreeDialog(
        parentId: parentId,
      ),
    );

    if (newTree == null){
      // 트리 생성에 실패했으니 아무 작업도 하지 않음
      return;
    }

    if (context.mounted) {
      GoRouter.of(context).push(AppRoutes.treeDetail.replaceFirst(':treeId', '${newTree!.id}?treeName=${newTree.name}&treeUrl=${newTree.url}')); // 기본 트리 ID로 변경
    }

  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // --- 툴바 영역 ---
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.lineGray)),
          ),
          child: Row(
            children: [
              // 아이콘 (모드에 따라 변경)
              Icon(
                _isSummaryMode 
                    ? Icons.auto_awesome 
                    : (_isError ? Icons.error_outline : CupertinoIcons.globe),
                size: 18,
                color: _isError && !_isSummaryMode ? Colors.red[300] : AppColors.darkGreen,
              ),
              const SizedBox(width: 8),
              // 타이틀 (모드에 따라 변경)
              Text(
                _isSummaryMode ? "AI 요약" : "웹 페이지 내용",
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const Spacer(),

              // 새로고침 버튼 (웹뷰 모드일 때만 표시)
              if (!_isSummaryMode)
                IconButton(
                  icon: const Icon(Icons.refresh, size: 20, color: Colors.black54),
                  onPressed: () {
                    setState(() => _isError = false);
                    _loadInitialUrl();
                  },
                  tooltip: "새로고침",
                ),
              const SizedBox(width: 8),

              // 하위 트리 추가 버튼
              OutlinedButton.icon(
                onPressed: () {
                  showNewTreeDialog(context, widget.treeId);
                },
                icon: const Icon(Icons.add, size: 16, color: Colors.black87),
                label: const Text("하위 트리 추가", style: TextStyle(color: Colors.black87, fontSize: 13)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.lineGray),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
              ),
              const SizedBox(width: 8),

              // [수정] 요약 보기/원본 보기 토글 버튼
              ElevatedButton.icon(
                onPressed: _toggleSummaryMode,
                // 요약 모드면 "원본 보기", 아니면 "요약 보기"
                icon: Icon(
                  _isSummaryMode ? Icons.web : Icons.auto_awesome, 
                  size: 16, 
                  color: _isSummaryMode ? AppColors.darkGreen : Colors.white
                ),
                label: Text(
                  _isSummaryMode ? "원본 보기" : "요약 보기",
                  style: TextStyle(
                    color: _isSummaryMode ? AppColors.darkGreen : Colors.white, 
                    fontSize: 13
                  )
                ),
                style: ElevatedButton.styleFrom(
                  // 요약 모드면 흰 배경(Outlined 느낌), 아니면 녹색 배경
                  backgroundColor: _isSummaryMode ? Colors.white : AppColors.darkGreen,
                  foregroundColor: _isSummaryMode ? AppColors.darkGreen : Colors.white,
                  side: _isSummaryMode ? const BorderSide(color: AppColors.darkGreen) : null,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  elevation: 0,
                ),
              ),

              if (widget.onExitFullScreen != null) ...[
                const SizedBox(width: 12),
                IconButton(
                  onPressed: widget.onExitFullScreen,
                  icon: const Icon(Icons.fullscreen_exit, color: Colors.black54),
                  tooltip: "전체화면 종료",
                ),
              ],
            ],
          ),
        ),

        // --- 메인 콘텐츠 영역 (웹뷰 OR 요약뷰) ---
        Expanded(
          child: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.lineGray),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: _isSummaryMode 
                  ? _buildSummaryView() // 요약 모드일 때
                  : WebViewWidget(controller: _controller), // 웹뷰 모드일 때
            ),
          ),
        ),
      ],
    );
  }

  // [추가] 요약 뷰 빌더
  Widget _buildSummaryView() {
    return StreamBuilder<GetSummaryResponse>(
      stream: _summaryStream,
      builder: (context, snapshot) {
        // 1. 데이터 없음 or 로딩 대기
        if (!snapshot.hasData) {
          return _buildLoadingView();
        }

        final response = snapshot.data!;
        final status = response.status; // "PENDING", "IN_PROGRESS", "COMPLETED", "FAILED"
        print("Summary Status: $status"); // 디버깅용 출력
        print("Summary Data: ${response.summary}"); // 디버깅용 출력

        // 2. 상태에 따른 UI 분기
        if (status == 'FAILED') {
          return _buildErrorView();
        } else if (status == 'COMPLETED') {
          return _buildCompletedView(response.summary ?? "");
        } else {
          // PENDING or IN_PROGRESS
          return _buildLoadingView();
        }
      },
    );
  }

  // 로딩 화면 (반짝이 아이콘 + 텍스트)
  Widget _buildLoadingView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_awesome, size: 48, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text(
            "요약 생성 중입니다!",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),
          const SizedBox(
            width: 24, 
            height: 24, 
            child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.darkGreen)
          ),
        ],
      ),
    );
  }

  // 완료 화면 (마크다운 렌더링)
  Widget _buildCompletedView(String summary) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 마크다운 렌더링
          MarkdownBody(
            data: summary,
            styleSheet: MarkdownStyleSheet(
              h1: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
              h2: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
              p: const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87),
              blockquote: const TextStyle(color: Colors.grey),
              code: const TextStyle(backgroundColor: Color(0xFFF5F5F5), fontFamily: 'monospace'),
            ),
            selectable: true, // 텍스트 복사 가능
          ),
        ],
      ),
    );
  }

  // 에러 화면
  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48, color: Colors.red[300]),
          const SizedBox(height: 16),
          const Text(
            "요약을 생성하지 못했습니다.",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // 스트림 재연결 (Retry)
              setState(() {
                _summaryStream = ref.read(forestRepositoryProvider).getSummary(widget.treeId);
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.darkGreen,
              foregroundColor: Colors.white,
            ),
            child: const Text("다시 시도"),
          ),
        ],
      ),
    );
  }
}
// ------------------------------------------------------------------------
// 3. MemoEditorView (메모 작성 및 동기화 로직)
// ------------------------------------------------------------------------

class MemoEditorView extends ConsumerStatefulWidget {
  final String treeId;
  final String treeName;

  const MemoEditorView({
    super.key,
    required this.treeId,
    required this.treeName,
  });

  @override
  ConsumerState<MemoEditorView> createState() => _MemoEditorViewState();
}

class _MemoEditorViewState extends ConsumerState<MemoEditorView> {
  final quill.QuillController _controller = quill.QuillController.basic();
  final FocusNode _focusNode = FocusNode();

  StreamSubscription? _changeSubscription;

  bool _isLoading = true;
  int _localVersion = 0;
  DateTime? _syncedAt;
  Timer? _debounceTimer;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadMemo();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _changeSubscription?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _setupChangeListener() {
    _changeSubscription?.cancel();
    _changeSubscription = _controller.document.changes.listen((quill.DocChange event) {
      if (_isLoading) return;
      if (event.source == quill.ChangeSource.local) {
        _onDocumentChanged();
      }
    });
  }

  Future<void> _loadMemo() async {
    try {
      final repository = ref.read(forestRepositoryProvider);
      final memo = await repository.getMemo(widget.treeId);
      final mdContent = memo.content;

      Delta finalDelta;

      if (mdContent.isEmpty) {
        finalDelta = Delta()..insert('\n');
      } else {
        var convertedDelta = MarkdownToDelta(
          markdownDocument: md.Document(
            extensionSet: md.ExtensionSet.gitHubFlavored,
          ),
        ).convert(mdContent);

        final deltaJson = convertedDelta.toJson();
        finalDelta = Delta.fromJson(deltaJson);

        if (finalDelta.isEmpty) {
          finalDelta = Delta()..insert('\n');
        } else {
          final lastOp = finalDelta.last;
          if (lastOp.data is String && !(lastOp.data as String).endsWith('\n')) {
            finalDelta.insert('\n');
          }
        }
      }

      if (mounted) {
        setState(() {
          _controller.document = quill.Document.fromDelta(finalDelta);
          _localVersion = memo.version;
          _isLoading = false;
        });
        _setupChangeListener();
      }
    } catch (e) {
      debugPrint("메모 불러오기 실패: $e");
      if (mounted) {
        setState(() {
          _controller.document = quill.Document()..insert(0, '\n');
          _isLoading = false;
        });
        _setupChangeListener();
      }
    }
  }

  void _onDocumentChanged() {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 1000), () {
      _saveMemo();
    });
  }

  Future<void> _saveMemo() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    try {
      final repository = ref.read(forestRepositoryProvider);

      final delta = _controller.document.toDelta();
      final markdownContent = DeltaToMarkdown().convert(delta);

      final memoToUpdate = Memo(
        treeId: widget.treeId,
        content: markdownContent,
        version: _localVersion,
      );

      final UpdateMemoResponse response = await repository.updateMemo(memoToUpdate, false);

      if (response.success) {
        if (mounted) {
          setState(() {
            _localVersion = response.newMemo.version;
            _syncedAt = DateTime.tryParse(response.syncedAt.toString()) ?? DateTime.now();
            _isSaving = false;
          });
          debugPrint("메모 저장 완료: v$_localVersion");
        }
      } else {
        debugPrint("메모 저장 실패: success=false");
        if (mounted) setState(() => _isSaving = false);
      }
    } catch (e) {
      debugPrint("메모 저장 실패 (Exception): $e");
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _applyFormat(quill.Attribute attribute) {
    _controller.formatSelection(attribute);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CupertinoActivityIndicator());
    }

    return Column(
      children: [
        // [수정] 1단: 메모 작성 타이틀
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.lineGray)),
          ),
          child: Row(
            children: [
              const Icon(CupertinoIcons.doc_text, size: 18, color: AppColors.darkGreen),
              const SizedBox(width: 8),
              const Text(
                "메모 작성",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),

        // [수정] 2단: 포맷팅 툴바 (배경색 변경)
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAF9), // 연한 회녹색 배경
            border: const Border(bottom: BorderSide(color: AppColors.lineGray)),
          ),
          child: Row(
            children: [
              _buildToolbarBtn("H1", () => _applyFormat(quill.Attribute.h1)),
              _buildToolbarBtn("H2", () => _applyFormat(quill.Attribute.h2)),
              _buildToolbarBtn("H3", () => _applyFormat(quill.Attribute.h3)),
              
              _divider(),
              
              _buildToolbarBtn(null, () => _applyFormat(quill.Attribute.bold), icon: Icons.format_bold),
              _buildToolbarBtn(null, () => _applyFormat(quill.Attribute.italic), icon: Icons.format_italic),
              _buildToolbarBtn(null, () => _applyFormat(quill.Attribute.codeBlock), icon: Icons.code),
              
              _divider(),
              
              _buildToolbarBtn(null, () => _applyFormat(quill.Attribute.ul), icon: Icons.format_list_bulleted),
              _buildToolbarBtn(null, () => _applyFormat(quill.Attribute.ol), icon: Icons.format_list_numbered),
              _buildToolbarBtn(null, () => _applyFormat(quill.Attribute.blockQuote), icon: Icons.format_quote),

              _divider(),

              // Undo/Redo 추가 (선택)
              _buildToolbarBtn(null, () => _controller.undo(), icon: Icons.undo),
              _buildToolbarBtn(null, () => _controller.redo(), icon: Icons.redo),
            ],
          ),
        ),

        // 에디터 영역
        Expanded(
          child: Container(
            color: Colors.white, // 배경색 흰색으로 변경
            padding: const EdgeInsets.all(32), // 여백을 넉넉하게
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 트리 제목 (H1 스타일)
                Text(
                  widget.treeName,
                  style: const TextStyle(
                    fontSize: 32, // 디자인에 맞춰 크게
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B4D3E), // 진한 녹색
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(color: AppColors.lineGray, thickness: 1),
                const SizedBox(height: 24),
                
                // QuillEditor
                Expanded(
                  child: quill.QuillEditor.basic(
                    controller: _controller,
                    focusNode: _focusNode,
                    config: const quill.QuillEditorConfig(
                      placeholder: '내용을 입력하세요...',
                      autoFocus: false,
                      expands: false,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // 하단 상태바
        Container(
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.lineGray)),
            color: Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (_isSaving) ...[
                const SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 2)),
                const SizedBox(width: 8),
                const Text("저장 중...", style: TextStyle(fontSize: 11, color: Colors.grey)),
              ] else if (_syncedAt != null) ...[
                const Icon(Icons.check_circle_outline, size: 14, color: AppColors.darkGreen),
                const SizedBox(width: 4),
                Text(
                  "동기화됨: ${DateFormat('HH:mm').format(_syncedAt!)}", // 시간만 표시하도록 포맷 변경
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _divider() {
    return Container(
      width: 1, 
      height: 20, 
      color: Colors.grey[300], 
      margin: const EdgeInsets.symmetric(horizontal: 8)
    );
  }

  Widget _buildToolbarBtn(String? text, VoidCallback onTap, {IconData? icon}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        hoverColor: Colors.black.withOpacity(0.05),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: text != null
              ? Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87))
              : Icon(icon, size: 18, color: Colors.black54),
        ),
      ),
    );
  }
}