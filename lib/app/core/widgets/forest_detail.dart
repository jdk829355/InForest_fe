import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 기존에 정의된 테마 및 프로바이더 임포트 가정
import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/core/widgets/create_tree_dialog.dart';
import 'package:inforest/app/data/generated/forest_service.pbgrpc.dart';
import 'package:inforest/app/features/home/main_layout_controller.dart';
import 'package:inforest/app/data/repositories/forest_repository.dart';
import 'package:inforest/app/providers/repository_providers.dart';

// 데이터 구조를 편하게 다루기 위한 로컬 모델 클래스 (gRPC 응답 매핑용)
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
  // TODO: 포레스트 설명 보이게 만들어야함
  const ForestDetailView({super.key});

  @override
  ConsumerState<ForestDetailView> createState() => _ForestDetailViewState();
}

class _ForestDetailViewState extends ConsumerState<ForestDetailView> {
  Future<TreeNode?>? _forestFuture;
  String? _currentForestId;

  // 데이터를 가져오는 메서드
  Future<TreeNode?> _fetchForestData(String forestId) async {
    try {
      final repository = ref.read(forestRepositoryProvider);
      
      // includeChildren: true로 호출
      final response = await repository.getForest(forestId, true);
      final rootData = response.forest.root;

      return _mapGrpcNodeToLocalNode(rootData);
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
    // 1. 현재 선택된 Forest ID 가져오기
    final mainLayoutState = ref.watch(mainLayoutStateProvider);
    final selectedId = mainLayoutState.selectedForestId;

    // ID가 변경되었다면 데이터 다시 로드
    if (selectedId != _currentForestId) {
      _currentForestId = selectedId;
      if (selectedId.isNotEmpty) {
        _forestFuture = _fetchForestData(selectedId);
      } else {
        _forestFuture = Future.value(null);
      }
    }

    if (selectedId.isEmpty) {
      return const Center(child: Text("선택된 포레스트가 없습니다."));
    }

    return Scaffold(
      backgroundColor: Colors.white, // 전체 배경
      body: FutureBuilder<TreeNode?>(
        future: _forestFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CupertinoActivityIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("오류가 발생했습니다: ${snapshot.error}"));
          }
          if (!snapshot.hasData || snapshot.data == null) {
            // 실제 로직 연동 전 UI 확인을 위한 Mock Data (테스트용)
            // 실제 데이터 연동 시에는 아래 주석 해제 및 위 Mock 리턴 제거
           return const Center(child: Text("데이터가 없습니다."));
          }

          // 실제 데이터 렌더링
          return SingleChildScrollView(
            padding: const EdgeInsets.all(40),
            child: _TreeRecursiveBuilder(
              node: snapshot.data!,
              isRoot: true,
              currentForestId: _currentForestId,
              onAdded: () async {
                _forestFuture = _fetchForestData(_currentForestId!);
                await _forestFuture;
                setState(() {});
              },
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
          name: node.name,
          url: node.url,
          isRoot: isRoot,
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
class _NodeCard extends StatelessWidget {
  final String name;
  final String? url;
  final bool isRoot;

  const _NodeCard({
    required this.name,
    this.url,
    this.isRoot = false,
  });

  @override
  Widget build(BuildContext context) {
    // 루트 노드 스타일
    if (isRoot) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.lightGreen, // 연한 초록 배경
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.darkGreen, // 짙은 초록 테두리
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  CupertinoIcons.tree,
                  color: AppColors.darkGreen,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            if (url != null && url!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                url!,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ],
        ),
      );
    }

    // 일반 자식 노드 스타일
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.lineGray, // 회색 테두리
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                CupertinoIcons.tree,
                color: AppColors.darkGreen,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          if (url != null && url!.isNotEmpty) ...[
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.only(left: 26), // 아이콘 너비만큼 들여쓰기
              child: Text(
                url!,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[500],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------------
// "+ 하위 트리 추가" 버튼
// ------------------------------------------------------------------------
class _AddChildButton extends StatelessWidget {
  final String treeId;
  final void Function()? onClosed;
  const _AddChildButton({required this.treeId, required this.onClosed});
  
  void showNewTreeDialog(BuildContext context, String parentId) async {
  await showDialog(
    context: context,
    barrierDismissible: true, // 바깥 클릭 시 닫힘 여부
    builder: (context) => NewTreeDialog(
      parentId: parentId,
    ),
  );
  onClosed?.call();
}

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // 하위 트리 추가 로직
        showNewTreeDialog(context, treeId);
        if (onClosed != null){
          onClosed!();
        }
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