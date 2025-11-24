import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inforest/app/core/models/forest.dart';
import 'package:inforest/app/core/widgets/create_forest_dialog.dart';
import 'package:inforest/app/core/widgets/modify_forest_dialog.dart';
import 'package:inforest/app/data/repositories/forest_repository.dart';
import 'package:inforest/app/features/home/main_layout_controller.dart';

import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/providers/repository_providers.dart';

class MainLayout extends ConsumerStatefulWidget {
  final Widget child;

  const MainLayout({
    super.key,
    required this.child,
  });

  @override
  ConsumerState<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends ConsumerState<MainLayout> {
  bool _isSidebarOpen = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadForests();
    });
  }

  // 포레스트 목록 로드 함수
  Future<void> _loadForests({String? selectId}) async {
    final mainLayoutNotifier = ref.read(mainLayoutStateProvider.notifier);
    final ForestRepository forestRepository = ref.read(forestRepositoryProvider);

    try {
      // 로딩 상태 표시 등이 필요하다면 여기서 처리 가능
      final forestsResponse = await forestRepository.getForestsByUser(false);
      
      final List<Forest> fList = forestsResponse.forests.map((forest) => Forest(
        id: forest.id,
        name: forest.name,
        depth: forest.depth,
        numTrees: forest.totalTrees,
        description: forest.description,
      )).toList();

      mainLayoutNotifier.setForestList(fList);

      // 선택 로직
      if (selectId != null) {
        mainLayoutNotifier.setSelectedId(selectId);
      } else if (fList.isNotEmpty && ref.read(mainLayoutStateProvider).selectedForestId.isEmpty) {
        mainLayoutNotifier.setSelectedId(fList.first.id);
      } else if (fList.isEmpty) {
        // 목록이 비었을 경우 선택 초기화
        mainLayoutNotifier.setSelectedId(''); 
      }

    } catch (e) {
      debugPrint("포레스트 목록 로드 실패: $e");
    }
  }

  void _toggleSidebar() {
    setState(() {
      _isSidebarOpen = !_isSidebarOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            width: _isSidebarOpen ? 260 : 0,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              child: SizedBox(
                width: 260,
                // [수정] onForestCreated, onRefresh 콜백 전달
                child: _Sidebar(
                  onForestCreated: (newId) => _loadForests(selectId: newId),
                  onRefresh: () => _loadForests(), // 삭제 후 목록 갱신용
                ),
              ),
            ),
          ),

          if (_isSidebarOpen) Container(width: 1, color: AppColors.lineGray),

          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 64,
                  child: _TopBar(
                    onMenuPressed: _toggleSidebar,
                  ),
                ),
                Container(height: 1, color: AppColors.lineGray),
                Expanded(
                  child: Container(
                    color: Colors.white,
                    child: widget.child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------------
// _Sidebar Component
// ------------------------------------------------------------------------

class _Sidebar extends ConsumerWidget {
  final Function(String newId) onForestCreated;
  final VoidCallback onRefresh; // [추가] 목록 새로고침 콜백

  const _Sidebar({
    required this.onForestCreated,
    required this.onRefresh,
  });

  Future<void> showNewForestDialog(BuildContext context) async {
    final newForestId = await showDialog<String>(
      animationStyle: AnimationStyle.noAnimation,
      context: context,
      barrierDismissible: true,
      builder: (context) => const NewForestDialog(),
    );

    if (newForestId != null && context.mounted) {
      onForestCreated(newForestId);
    }
  }

  // [추가] 포레스트 삭제 로직
  Future<void> _deleteForest(BuildContext context, WidgetRef ref, String forestId) async {
    // 1. 삭제 확인 다이얼로그 (선택 사항)
    final confirm = await showDialog<bool>(
      animationStyle: AnimationStyle.noAnimation,
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("포레스트 삭제"),
        content: const Text("정말로 이 포레스트를 삭제하시겠습니까?\n포함된 모든 트리가 삭제됩니다."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text("취소")),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true), 
            child: const Text("삭제", style: TextStyle(color: Colors.red))
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      // ---------------------------------------------------------
      // [TODO] gRPC 삭제 함수 호출 공간
      // ---------------------------------------------------------
      await ref.read(forestRepositoryProvider).deleteForest(forestId);
      
      debugPrint("Deleting forest: $forestId ...");

      // ---------------------------------------------------------
      
      // 3. 완료 후 목록 새로고침
      onRefresh();

    } catch (e) {
      debugPrint("삭제 실패: $e");
      // 에러 스낵바 표시 등
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('포레스트 삭제에 실패했습니다: $e')),
        );
      }
    }
  }


  Future<void> showModifyForestDialog(BuildContext context, WidgetRef ref, String forestId) async {
    await showDialog<bool?>(
      animationStyle: AnimationStyle.noAnimation,
      context: context,
      barrierDismissible: true,
      builder: (context) => ModifyForestDialog(
        forestId: forestId,
        currentName: ref.watch(mainLayoutStateProvider.notifier).getForestNameById(forestId), 
        currentDescription: ref.watch(mainLayoutStateProvider.notifier).getForestDescriptionById(forestId), 
      ),
    );

 
    onForestCreated(forestId);
    
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mainLayoutNotifier = ref.read(mainLayoutStateProvider.notifier);
    final mainLayoutState = ref.watch(mainLayoutStateProvider);

    return Container(
      color: AppColors.sidebarBg,
      height: MediaQuery.of(context).size.height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
            child: Row(
              children: [
                const Icon(
                  CupertinoIcons.tree,
                  color: AppColors.darkGreen,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'InForest',
                  style: TextStyle(
                    fontFamily: 'SanFranciscoDisplay',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              height: 44,
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                color: AppColors.darkGreen,
                borderRadius: BorderRadius.circular(8),
                onPressed: () => showNewForestDialog(context),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: Colors.white, size: 20),
                    SizedBox(width: 6),
                    Text(
                      '새 포레스트',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Text(
              '포레스트 목록',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: mainLayoutNotifier.getForestList().length,
              itemBuilder: (_, idx) {
                final forest = mainLayoutNotifier.getForestList()[idx];
                return _SidebarItem(
                  id: forest.id,
                  title: forest.name,
                  subtitle: '트리 ${forest.numTrees}개 · 깊이 ${forest.depth}',
                  isSelected: forest.id == mainLayoutState.selectedForestId,
                  // [추가] 이벤트 핸들러 전달
                  onTap: () => mainLayoutNotifier.setSelectedId(forest.id),
                  onEdit: () => showModifyForestDialog(context, ref, forest.id),
                  onDelete: () => _deleteForest(context, ref, forest.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final String id;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _SidebarItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE6E6E6) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.only(left: 12, top: 12, bottom: 12, right: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    CupertinoIcons.arrow_branch,
                    size: 18,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(width: 10),
                
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isSelected ? AppColors.darkGreen : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),

                // 수정/삭제 메뉴 버튼
                SizedBox(
                  width: 32,
                  height: 32,
                  child: PopupMenuButton<String>(
                    // [수정됨] 배경색을 회색으로 설정
                    color: Colors.grey[100], 
                    surfaceTintColor: Colors.transparent, // Material 3 틴트 제거
                    popUpAnimationStyle: AnimationStyle.noAnimation,
                    icon: Icon(
                      Icons.more_horiz, 
                      size: 18, 
                      color: isSelected ? Colors.black54 : Colors.grey[400]
                    ),
                    padding: EdgeInsets.zero,
                    onSelected: (value) {
                      if (value == 'edit') {
                        onEdit();
                      } else if (value == 'delete') {
                        onDelete();
                      }
                    },
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                      const PopupMenuItem<String>(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 16, color: Colors.black54),
                            SizedBox(width: 8),
                            Text('수정', style: TextStyle(fontSize: 14)),
                          ],
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete, size: 16, color: Colors.redAccent),
                            SizedBox(width: 8),
                            Text('삭제', style: TextStyle(fontSize: 14, color: Colors.redAccent)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class _TopBar extends ConsumerWidget {
  final VoidCallback onMenuPressed;

  const _TopBar({
    required this.onMenuPressed,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // [수정] ref.watch를 사용하여 상태 변경 감지
    // 이것이 없으면 setSelectedId가 호출되어도 TopBar는 다시 그려지지 않습니다.
    ref.watch(mainLayoutStateProvider);

    final MainLayoutNotifier mainLayoutNotifier = ref.read(mainLayoutStateProvider.notifier);
    // watch로 인해 리빌드 될 때, 변경된 상태 기반으로 새로운 Forest 정보를 가져옵니다.
    final selectedForest = mainLayoutNotifier.getSelectedForest();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.menu, color: Colors.grey[600], size: 20),
            onPressed: onMenuPressed,
            splashRadius: 20,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 16),
          
          // 선택된 숲의 이름 표시
          Text(
            // 선택된 숲이 null일 경우(로딩 전 등) 대비
            selectedForest.name ?? '선택된 포레스트 없음', 
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              decoration: TextDecoration.none,
            ),
          ),
          
          const Spacer(),

          Container(
            height: 36,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.lineGray),
              borderRadius: BorderRadius.circular(6),
            ),
            child: CupertinoButton(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              onPressed: () {},
              child: Row(
                children: [
                  Icon(CupertinoIcons.doc_text, size: 16, color: Colors.black87),
                  const SizedBox(width: 6),
                  const Text(
                    '포레스트 요약',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}