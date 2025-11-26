import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/core/widgets/create_tree_dialog.dart';
import 'package:inforest/app/data/generated/forest_service.pbgrpc.dart';
import 'package:inforest/app/features/home/main_layout_controller.dart';
import 'package:inforest/app/providers/repository_providers.dart';

// [추가] 화면에 필요한 데이터를 묶어주는 래퍼 클래스
class ForestData {
  final String description;
  final TreeNode rootNode;

  ForestData({
    required this.description,
    required this.rootNode,
  });
}

// 데이터 구조를 편하게 다루기 위한 로컬 모델 클래스
class TreeNode {
  final String id;
  final String name;
  final String? url;
  final List<TreeNode> children;

  TreeNode({
    required this.id,
    required this.name,
    this.url,
    this.children = const [],
  });

  factory TreeNode.fromJson(Map<String, dynamic> json) {
    var childrenList = <TreeNode>[];
    if (json['children'] != null) {
      childrenList = (json['children'] as List)
          .map((e) => TreeNode.fromJson(e))
          .toList();
    }
    return TreeNode(
      id: json['id'] ?? '',
      name: json['name'] ?? '이름 없음',
      url: json['url'],
      children: childrenList,
    );
  }
}

class ForestDetailView extends ConsumerStatefulWidget {
  const ForestDetailView({super.key, this.forestId});
  final String? forestId;

  @override
  ConsumerState<ForestDetailView> createState() => _ForestDetailViewState();
}

class _ForestDetailViewState extends ConsumerState<ForestDetailView> {
  // [수정] TreeNode? -> ForestData? 로 변경하여 설명 데이터도 포함
  Future<ForestData?>? _forestFuture;
  String? _currentForestId;

  @override
  void initState() {
    super.initState();
    if(widget.forestId == null || widget.forestId!.isEmpty) {
        _currentForestId = ref.read(mainLayoutStateProvider).forestList[0].id;
    }
    if (widget.forestId != null || widget.forestId!.isNotEmpty) {
      _currentForestId = widget.forestId;
      _forestFuture = _fetchForestData(widget.forestId!);
    }
  }

  // 데이터를 가져오는 메서드
  Future<ForestData?> _fetchForestData(String forestId) async {
    if(widget.forestId == null || widget.forestId!.isEmpty) {
        _currentForestId = ref.read(mainLayoutStateProvider).forestList[0].id;
    }
    try {
      final repository = ref.read(forestRepositoryProvider);
      
      // includeChildren: true로 호출
      final response = await repository.getForest(forestId, true);
      if(mounted == false) return null;
      // [수정] 응답에서 설명(description)과 루트 노드(root)를 모두 추출
      final forestDescription = response.forest.description; // gRPC 필드명 확인 필요
      final rootData = response.forest.root;

      return ForestData(
        description: forestDescription,
        rootNode: _mapGrpcNodeToLocalNode(rootData),
      );
    } catch (e) {
      debugPrint("Forest 데이터 로드 실패: $e");
      return null;
    }
  }
  
  TreeNode _mapGrpcNodeToLocalNode(Tree grpcNode) {
    if (grpcNode.children.isEmpty){
      return TreeNode(id: grpcNode.id, name: grpcNode.name, url: grpcNode.url, children: []);
    }
    return TreeNode(
      id: grpcNode.id,
      name: grpcNode.name,
      url: grpcNode.url,
      children: grpcNode.children.map<TreeNode>((child) => _mapGrpcNodeToLocalNode(child)).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final MainLayoutNotifier mainLayoutNotifier = ref.watch(mainLayoutStateProvider.notifier);
    final MainLayoutState mainLayoutState = ref.watch(mainLayoutStateProvider);
    final selectedId = mainLayoutState.selectedForestId;
    final description = mainLayoutNotifier.getForestDescriptionById(selectedId);
    //mainLayoutNotifier.setSelectedId(_currentForestId ?? '');

    if (selectedId != _currentForestId) {
      _currentForestId = selectedId;
      if (selectedId.isNotEmpty) {
        _forestFuture = _fetchForestData(selectedId);
      } else {
        _forestFuture = Future.value(null);
      }
    }

    if (selectedId.isEmpty && ref.read(mainLayoutStateProvider).forestList.isEmpty) {
      return const Center(child: Text("선택된 포레스트가 없습니다."));
    }

    if (selectedId.isEmpty && ref.read(mainLayoutStateProvider).forestList.isNotEmpty) {
      _currentForestId = ref.read(mainLayoutStateProvider).forestList[0].id;
      _forestFuture = _fetchForestData(_currentForestId!);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder<ForestData?>( // [수정] 제네릭 타입 변경
        future: _forestFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CupertinoActivityIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("오류가 발생했습니다: ${snapshot.error}"));
          }
          if (!snapshot.hasData || snapshot.data == null) {
           return const Center(child: Text("데이터가 없습니다."));
          }

          final forestData = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // [추가] 포레스트 설명 표시 UI
                if (description.isNotEmpty) ...[
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24), // 설명과 트리 사이 간격
                ],

                // 트리 구조 빌더
                _TreeRecursiveBuilder(
                  node: forestData.rootNode,
                  isRoot: true,
                  currentForestId: _currentForestId,
                  onAdded: () async {
                    // Future 재할당을 통해 화면 갱신 유도
                    setState(() {
                      _forestFuture = _fetchForestData(_currentForestId!);
                    });
                    await _forestFuture;
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ------------------------------------------------------------------------
// 재귀적으로 트리를 그리는 위젯
// ------------------------------------------------------------------------
class _TreeRecursiveBuilder extends StatelessWidget {
  final TreeNode node;
  final bool isRoot;
  final String? _currentForestId;
  final void Function()? onAdded;



  const _TreeRecursiveBuilder({
    required this.node,
    this.isRoot = false,
    String? currentForestId,
    this.onAdded,
  }) : _currentForestId = currentForestId;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. 노드 카드 렌더링
        _NodeCard(
          id: node.id, // [추가] ID 전달
          name: node.name,
          url: node.url,
          isRoot: isRoot,
          whenPop: onAdded,
          onDelete: onAdded,
        ),

        // 2. 하위 트리 추가 버튼 (바로 아래에 위치)
        Padding(
          padding: EdgeInsets.only(left: isRoot ? 0 : 24, top: 12, bottom: 12),
          child: _AddChildButton(treeId: node.id, onClosed: onAdded,),
        ),

        // 3. 자식 노드들 렌더링 (재귀)
        if (node.children.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 20), // 들여쓰기
            child: Container(
              // 왼쪽 회색 수직선 (트리 구조선)
              decoration: const BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: AppColors.lineGray,
                    width: 1.5,
                  ),
                ),
              ),
              padding: const EdgeInsets.only(left: 24), // 선과 자식 노드 사이 간격
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: node.children.map((childNode) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _TreeRecursiveBuilder(
                      node: childNode,
                      isRoot: false,
                      currentForestId: _currentForestId,
                      onAdded: onAdded,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
      ],
    );
  }
}

// ------------------------------------------------------------------------
// 노드 카드 위젯 (루트/자식 스타일에 따라 분기)
// ------------------------------------------------------------------------
// [변경] Riverpod의 ref를 사용하기 위해 ConsumerWidget으로 변경
class _NodeCard extends ConsumerWidget {
  final String id;
  final String name;
  final String? url;
  final bool isRoot;
  final Object? whenPop;
  
  // 삭제 후 UI 갱신(목록 다시 불러오기 등)을 위한 콜백
  final VoidCallback? onDelete;

  const _NodeCard({
    required this.id, 
    required this.name,
    this.url,
    this.isRoot = false,
    required this.whenPop,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 스타일 정의
    final BoxDecoration decoration = isRoot
        ? BoxDecoration(
            color: AppColors.lightGreen,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.darkGreen, width: 1.5),
          )
        : BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.lineGray),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          );

    return Container(
      width: double.infinity,
      decoration: decoration,
      child: Material(
        color: Colors.transparent, 
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            GoRouter.of(context).push(
              '/tree/$id?treeName=$name&treeUrl=${url ?? ''}', 
              extra: {'whenPop': whenPop},
            );
          },
          child: Padding(
            padding: EdgeInsets.all(isRoot ? 24 : 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: isRoot ? [
                    Icon(
                      CupertinoIcons.tree,
                      color: AppColors.darkGreen,
                      size: isRoot ? 20 : 18,
                    ),
                    const SizedBox(width: 8),
                    
                    Expanded(
                      child: Text(
                        name,
                        style: TextStyle(
                          fontSize: isRoot ? 16 : 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ] : [
                    Icon(
                      CupertinoIcons.tree,
                      color: AppColors.darkGreen,
                      size: isRoot ? 20 : 18,
                    ),
                    const SizedBox(width: 8),
                    
                    Expanded(
                      child: Text(
                        name,
                        style: TextStyle(
                          fontSize: isRoot ? 16 : 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    // 삭제 버튼
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: const Icon(CupertinoIcons.trash, size: 18),
                        color: Colors.grey[400],
                        tooltip: '트리 삭제',
                        onPressed: () {
                          // [구현부] 삭제 다이얼로그 호출
                          _showDeleteDialog(context, ref);
                        },
                      ),
                    ),
                  ],
                ),
                if (url != null && url!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Padding(
                    padding: isRoot 
                        ? EdgeInsets.zero 
                        : const EdgeInsets.only(left: 26),
                    child: Text(
                      url!,
                      style: TextStyle(
                        fontSize: isRoot ? 14 : 13,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  // [추가] 삭제 확인 및 Cascade 옵션 다이얼로그
  void _showDeleteDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        bool isCascade = false; // 체크박스 상태

        // 다이얼로그 내부 상태 변경을 위해 StatefulBuilder 사용
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text("트리 삭제"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("정말로 이 트리를 삭제하시겠습니까?"),
                  const SizedBox(height: 16),
                  
                  // Cascade 옵션 체크박스
                  InkWell(
                    onTap: () {
                      setState(() {
                        isCascade = !isCascade;
                      });
                    },
                    child: Row(
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(
                            value: isCascade,
                            activeColor: AppColors.darkGreen,
                            onChanged: (value) {
                              setState(() {
                                isCascade = value ?? false;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text("하위 트리도 모두 삭제"),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(foregroundColor: Colors.grey),
                  child: const Text("취소"),
                ),
                TextButton(
                  onPressed: () async {
                    try {
                      // 1. 저장소 호출하여 삭제 수행
                      await ref.read(forestRepositoryProvider)
                          .deleteTree(id, isCascade);

                      // 2. 다이얼로그 닫기
                      if (context.mounted) {
                        Navigator.of(context).pop();
                      }

                      // 3. 부모 위젯에 알림 (목록 새로고침 등)
                      onDelete?.call();

                    } catch (e) {
                      debugPrint("트리 삭제 실패: $e");
                      // 에러 발생 시 사용자에게 알림 (선택 사항)
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("삭제 중 오류가 발생했습니다.")),
                        );
                      }
                    }
                  },
                  style: TextButton.styleFrom(foregroundColor: Colors.red),
                  child: const Text("삭제"),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
// ------------------------------------------------------------------------
// "+ 하위 트리 추가" 버튼 (기존과 동일)
// ------------------------------------------------------------------------
class _AddChildButton extends StatelessWidget {
  final String treeId;
  final void Function()? onClosed;
  const _AddChildButton({required this.treeId, required this.onClosed});
  
  void showNewTreeDialog(BuildContext context, String parentId) async {
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => NewTreeDialog(
        parentId: parentId,
      ),
    );
    // 다이얼로그가 닫힌 후 콜백 실행 (화면 갱신)
    onClosed?.call();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showNewTreeDialog(context, treeId);
      },
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.add, size: 16, color: AppColors.darkGreen),
            const SizedBox(width: 4),
            const Text(
              "하위 트리 추가",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}