import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/quill_delta.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

// 패키지
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:markdown_quill/markdown_quill.dart';
import 'package:markdown/markdown.dart' as md;

// 앱 내부 임포트
import 'package:inforest/app/data/generated/forest_service.pb.dart';
import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/providers/repository_providers.dart';
import 'package:inforest/app/core/widgets/create_tree_dialog.dart';
import 'package:inforest/app/routing/app_routes.dart';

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

          // 2. 메인 콘텐츠 (Resizable Split View 적용)
          Expanded(
            child: ResizableSplitView(
              left: WebPageView(
                treeId: treeId,
                url: treeUrl,
                onExitFullScreen: isFullScreen
                    ? () => ref.read(fullScreenProvider.notifier).state = false
                    : null,
                whenPop: whenPop,
              ),
              right: MemoEditorView(treeId: treeId, treeName: treeName),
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
              if (whenPop != null) whenPop!();
            },
            icon: const Icon(Icons.arrow_back, size: 20, color: Colors.black87),
            label: const Text("포레스트로 돌아가기", style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
            style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), foregroundColor: Colors.grey[200]),
          ),
          Container(height: 24, width: 1, color: AppColors.lineGray, margin: const EdgeInsets.symmetric(horizontal: 16)),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(treeName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 2),
              Row(children: [const Icon(CupertinoIcons.globe, size: 12, color: AppColors.darkGreen), const SizedBox(width: 4), Text(treeUrl, style: const TextStyle(fontSize: 12, color: Colors.grey))]),
            ],
          ),
          const Spacer(),
          IconButton(onPressed: () => ref.read(fullScreenProvider.notifier).state = true, icon: const Icon(Icons.fullscreen, color: Colors.black54), tooltip: "전체화면"),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------------
// [추가] ResizableSplitView (좌우 크기 조절 위젯)
// ------------------------------------------------------------------------
class ResizableSplitView extends StatefulWidget {
  final Widget left;
  final Widget right;
  final double dividerWidth;

  const ResizableSplitView({
    super.key,
    required this.left,
    required this.right,
    this.dividerWidth = 8.0,
  });

  @override
  State<ResizableSplitView> createState() => _ResizableSplitViewState();
}

class _ResizableSplitViewState extends State<ResizableSplitView> {
  double _ratio = 0.5;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final totalWidth = constraints.maxWidth;
        final leftWidth = totalWidth * _ratio;
        final rightWidth = totalWidth - leftWidth;

        return Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: leftWidth,
              child: widget.left,
            ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: rightWidth,
              child: widget.right,
            ),
            Positioned(
              left: leftWidth - (widget.dividerWidth / 2),
              top: 0,
              bottom: 0,
              width: widget.dividerWidth,
              child: MouseRegion(
                cursor: SystemMouseCursors.resizeColumn,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onPanUpdate: (details) {
                    setState(() {
                      _ratio += details.delta.dx / totalWidth;
                      if (_ratio < 0.1) _ratio = 0.1;
                      if (_ratio > 0.9) _ratio = 0.9;
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Container(
                        width: 1,
                        color: AppColors.lineGray, 
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ------------------------------------------------------------------------
// 2. WebPageView
// ------------------------------------------------------------------------
class WebPageView extends StatefulWidget {
  final String treeId;
  final String url;
  final VoidCallback? onExitFullScreen;
  final Function? whenPop;

  const WebPageView({
    super.key,
    required this.treeId,
    required this.url,
    this.onExitFullScreen,
    this.whenPop,
  });

  @override
  State<WebPageView> createState() => _WebPageViewState();
}

class _WebPageViewState extends State<WebPageView> {
  late final WebViewController _controller;
  bool _isError = false;
  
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
          onProgress: (int progress) {},
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {
            debugPrint("웹뷰 로드 에러: ${error.description}");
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
    setState(() { _isError = true; });
    _controller.loadHtmlString('<html><body><h2>Error</h2><p>$errorMessage</p></body></html>');
  }

  void _toggleSummaryMode() {
    setState(() {
      _isSummaryMode = !_isSummaryMode;
      if (_isSummaryMode) {
        // ConsumerWidget이 아니므로 Consumer를 쓰거나 context를 통해 접근해야 함.
        // 여기서는 간단히 Consumer 위젯 내부에서 처리하도록 함 (아래 build 참조)
      } else {
        _summaryStream = null;
      }
    });
  }

  void showNewTreeDialog(BuildContext context, String parentId) async {
    final currentUrl = await _controller.currentUrl();
    Tree? newTree;
    if(mounted){
        newTree = await showDialog<Tree>(
        context: context,
        barrierDismissible: true,
        builder: (context) => NewTreeDialog(parentId: parentId, initialUrl: currentUrl),
      );
      if (newTree == null) return;
    }


    if (context.mounted) {
      GoRouter.of(context).push(AppRoutes.treeDetail.replaceFirst(':treeId', '${newTree!.id}?treeName=${newTree.name}&treeUrl=${newTree.url}'), extra: {
        'whenPop': widget.whenPop,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      // [수정] 자식 위젯(툴바, 웹뷰 컨테이너)이 가로로 꽉 차게 설정
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 툴바
        Container(
          height: 60, 
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.lineGray)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Consumer(
              builder: (context, ref, child) {
                return Row(
                  children: [
                    Icon(
                      _isSummaryMode 
                          ? Icons.auto_awesome 
                          : (_isError ? Icons.error_outline : CupertinoIcons.globe),
                      size: 18,
                      color: _isError && !_isSummaryMode ? Colors.red[300] : AppColors.darkGreen,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _isSummaryMode ? "AI 요약" : "웹 페이지 내용",
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    
                    const SizedBox(width: 16), 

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

                    OutlinedButton.icon(
                      onPressed: () => showNewTreeDialog(context, widget.treeId),
                      icon: const Icon(Icons.add, size: 16, color: Colors.black87),
                      label: const Text("하위 트리 추가", style: TextStyle(color: Colors.black87, fontSize: 13)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.lineGray),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      ),
                    ),
                    const SizedBox(width: 8),

                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _isSummaryMode = !_isSummaryMode;
                          if (_isSummaryMode) {
                            _summaryStream = ref.read(forestRepositoryProvider).getSummary(widget.treeId);
                          } else {
                            _summaryStream = null;
                          }
                        });
                      },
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
                );
              },
            ),
          ),
        ),

        // 콘텐츠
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
              child: _isSummaryMode ? _buildSummaryView() : WebViewWidget(controller: _controller),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryView() {
    return StreamBuilder<GetSummaryResponse>(
      stream: _summaryStream,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return _buildLoadingView();
        final response = snapshot.data!;
        final status = response.status;
        if (status == 'FAILED') return _buildErrorView();
        else if (status == 'COMPLETED') return _buildCompletedView(response.summary ?? "");
        else return _buildLoadingView();
      },
    );
  }

  Widget _buildLoadingView() {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.auto_awesome, size: 48, color: Colors.grey[400]), const SizedBox(height: 16), const Text("요약 생성 중입니다!", style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500)), const SizedBox(height: 24), const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.darkGreen))]));
  }

  Widget _buildCompletedView(String summary) {
    return SingleChildScrollView(padding: const EdgeInsets.all(32), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [MarkdownBody(data: summary, styleSheet: MarkdownStyleSheet(h1: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87), h2: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87), p: const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87), blockquote: const TextStyle(color: Colors.grey), code: const TextStyle(backgroundColor: Color(0xFFF5F5F5), fontFamily: 'monospace')), selectable: true)]));
  }

  Widget _buildErrorView() {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.error_outline, size: 48, color: Colors.red[300]), const SizedBox(height: 16), const Text("요약을 생성하지 못했습니다.", style: TextStyle(fontSize: 16, color: Colors.grey)), const SizedBox(height: 16), 
    // Consumer 사용
    Consumer(builder: (context, ref, _) {
      return ElevatedButton(
        onPressed: () { setState(() { _summaryStream = ref.read(forestRepositoryProvider).getSummary(widget.treeId); }); }, 
        style: ElevatedButton.styleFrom(backgroundColor: AppColors.darkGreen, foregroundColor: Colors.white), 
        child: const Text("다시 시도"));
    })
    ]));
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

  // [수정] 툴바 버튼 동작: 토글 방식 적용
  void _toggleAttribute(quill.Attribute attribute) {
    // 현재 선택된 영역의 스타일 가져오기
    final currentStyle = _controller.getSelectionStyle();

    // 이미 해당 속성이 적용되어 있는지 확인
    final isApplied = currentStyle.containsKey(attribute.key) &&
        currentStyle.attributes[attribute.key]!.value == attribute.value;

    if (isApplied) {
      // 이미 적용되어 있다면 속성 제거 (기본 스타일로 복귀)
      if (attribute.key == 'header') {
        // 헤더의 경우 header: null을 적용하여 일반 텍스트로
        _controller.formatSelection(const quill.Attribute('header', quill.AttributeScope.block, null));
      } else if (attribute.key == 'bold') {
        _controller.formatSelection(const quill.Attribute('bold', quill.AttributeScope.inline, null));
      } else if (attribute.key == 'italic') {
        _controller.formatSelection(const quill.Attribute('italic', quill.AttributeScope.inline, null));
      } else if (attribute.key == 'code-block') {
        _controller.formatSelection(const quill.Attribute('code-block', quill.AttributeScope.block, null));
      } else if (attribute.key == 'list') {
        _controller.formatSelection(const quill.Attribute('list', quill.AttributeScope.block, null));
      } else if (attribute.key == 'blockquote') {
        _controller.formatSelection(const quill.Attribute('blockquote', quill.AttributeScope.block, null));
      }
    } else {
      // 적용되어 있지 않다면 속성 적용
      _controller.formatSelection(attribute);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CupertinoActivityIndicator());
    }

    return Column(
      // [수정 1] 자식 위젯들이 가로로 꽉 차게 설정
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1단: 메모 작성 타이틀
        Container(
          height: 60,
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
        
        // [수정 2] 포맷팅 툴바: width를 double.infinity로 설정하여 배경색이 꽉 차게 함
        Container(
          height: 48,
          width: double.infinity, // 가로 꽉 채우기
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAF9),
            border: const Border(bottom: BorderSide(color: AppColors.lineGray)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                _buildToolbarBtn("H1", () => _toggleAttribute(quill.Attribute.h1)),
                _buildToolbarBtn("H2", () => _toggleAttribute(quill.Attribute.h2)),
                _buildToolbarBtn("H3", () => _toggleAttribute(quill.Attribute.h3)),
                
                _divider(),
                
                _buildToolbarBtn(null, () => _toggleAttribute(quill.Attribute.bold), icon: Icons.format_bold),
                _buildToolbarBtn(null, () => _toggleAttribute(quill.Attribute.italic), icon: Icons.format_italic),
                _buildToolbarBtn(null, () => _toggleAttribute(quill.Attribute.codeBlock), icon: Icons.code),
                
                _divider(),
                
                _buildToolbarBtn(null, () => _toggleAttribute(quill.Attribute.ul), icon: Icons.format_list_bulleted),
                _buildToolbarBtn(null, () => _toggleAttribute(quill.Attribute.ol), icon: Icons.format_list_numbered),
                _buildToolbarBtn(null, () => _toggleAttribute(quill.Attribute.blockQuote), icon: Icons.format_quote),

                _divider(),

                _buildToolbarBtn(null, () => _controller.undo(), icon: Icons.undo),
                _buildToolbarBtn(null, () => _controller.redo(), icon: Icons.redo),
              ],
            ),
          ),
        ),

        // 에디터 영역
        Expanded(
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.treeName,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B4D3E),
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(color: AppColors.lineGray, thickness: 1),
                const SizedBox(height: 24),
                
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
                  "동기화됨: ${DateFormat('HH:mm').format(_syncedAt!)}",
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