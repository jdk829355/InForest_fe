import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inforest/app/core/models/forest.dart';
import 'package:inforest/app/core/widgets/create_forest_dialog.dart';
import 'package:inforest/app/core/widgets/modify_forest_dialog.dart';
import 'package:inforest/app/data/repositories/forest_repository.dart';
import 'package:inforest/app/features/home/main_layout_controller.dart';

import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/providers/repository_providers.dart';
import 'package:inforest/app/routing/app_routes.dart';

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

  Future<void> _loadForests({String? selectId}) async {
    if (!mounted) return;
    final mainLayoutNotifier = ref.read(mainLayoutStateProvider.notifier);
    final ForestRepository forestRepository = ref.read(forestRepositoryProvider);

    try {
      final forestsResponse = await forestRepository.getForestsByUser(false);
      if (!mounted) return;
      
      final List<Forest> fList = forestsResponse.forests.map((forest) => Forest(
        id: forest.id,
        name: forest.name,
        depth: forest.depth,
        numTrees: forest.totalTrees,
        description: forest.description,
      )).toList();

      setState(() {
        mainLayoutNotifier.setForestList(fList);
      });
      
      if (selectId != null) {
        mainLayoutNotifier.setSelectedId(selectId);
      } else if (fList.isNotEmpty && ref.read(mainLayoutStateProvider).selectedForestId.isEmpty) {
        mainLayoutNotifier.setSelectedId(fList.first.id);
      } else if (fList.isEmpty) {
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
    // 전체 화면 상태 구독
    final isFullScreen = ref.watch(fullScreenProvider);
    
    // [디버깅] 상태가 제대로 변하는지 콘솔에서 확인하세요.
    print("MainLayout Rebuild - isFullScreen: $isFullScreen");

    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. 좌측 사이드바 영역
          // [수정] AnimatedContainer -> SingleChildScrollView -> SizedBox 구조
          ClipRect(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOutQuart,
              // 전체화면이면 0, 아니면(열림260 / 닫힘0)
              width: isFullScreen ? 0 : (_isSidebarOpen ? 260 : 0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const NeverScrollableScrollPhysics(), // 사용자가 스크롤 못하게 막음
                child: SizedBox(
                  width: 260, // 내부 콘텐츠 너비 고정
                  child: _Sidebar(
                    onForestCreated: (newId) => _loadForests(selectId: newId),
                    onRefresh: () => _loadForests(), 
                  ),
                ),
              ),
            ),
          ),

          // 사이드바 구분선 (전체화면이 아니고 사이드바가 열려있을 때만)
          if (!isFullScreen && _isSidebarOpen) 
            Container(width: 1, color: AppColors.lineGray),

          // 2. 우측 메인 영역
          Expanded(
            child: Column(
              children: [
                // 상단 툴바 영역
                // [수정] AnimatedContainer -> SingleChildScrollView -> SizedBox 구조
                ClipRect(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOutQuart,
                    // 전체화면이면 0, 아니면 64
                    height: isFullScreen ? 0 : 64,
                    child: SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: SizedBox(
                        height: 64, // 내부 콘텐츠 높이 고정
                        child: _TopBar(onMenuPressed: _toggleSidebar),
                      ),
                    ),
                  ),
                ),
                
                // 툴바 구분선 (전체화면이 아닐 때만)
                if (!isFullScreen) 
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
  final VoidCallback onRefresh; 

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
    if (context.mounted == false) return;
    if (newForestId != null && context.mounted) {
      onForestCreated(newForestId);
    }
  }

  Future<void> _deleteForest(BuildContext context, WidgetRef ref, String forestId) async {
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
      await ref.read(forestRepositoryProvider).deleteForest(forestId);
      debugPrint("Deleting forest: $forestId ..."); // 홈으로 이동
      onRefresh();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('포레스트가 삭제되었습니다.')),
        );
        GoRouter.of(context).go(AppRoutes.forestDetail.replaceFirst(':forestId',':'));
      }
    } catch (e) {
      debugPrint("삭제 실패: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('포레스트 삭제에 실패했습니다: $e')),
        );
      }
    }
  }

  Future<void> showModifyForestDialog(BuildContext context, WidgetRef ref, String forestId) async {
    // [수정] 결과를 받아와서 처리
    final result = await showDialog<bool>(
      animationStyle: AnimationStyle.noAnimation,
      context: context,
      barrierDismissible: true,
      builder: (context) => ModifyForestDialog(
        forestId: forestId,
        currentName: ref.read(mainLayoutStateProvider.notifier).getForestNameById(forestId), 
        currentDescription: ref.read(mainLayoutStateProvider.notifier).getForestDescriptionById(forestId), 
      ),
    );

    // 수정 성공 시 목록 갱신 및 상세 페이지 갱신 트리거
    if (result == true) {
      onRefresh(); // 사이드바 목록 갱신
      ref.read(forestRefreshProvider.notifier).state++; // 상세 페이지 리로드 신호
    }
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
                  onTap: () => {
                    mainLayoutNotifier.setSelectedId(forest.id),
                    GoRouter.of(context).go('/forest/${forest.id}')
                  },
                  onEdit: () => showModifyForestDialog(context, ref, forest.id),
                  onDelete: () => _deleteForest(context, ref, forest.id),
                );
              },
            ),
          ),
          
          // [추가] 로그아웃 버튼
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                // TODO: 로그아웃 로직 (예: 토큰 삭제, 로그인 페이지로 이동)
                ref.read(authRepositoryProvider).signOut();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 20, color: Colors.grey[700]),
                    const SizedBox(width: 12),
                    Text(
                      "로그아웃",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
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
                    color: Colors.grey[100], 
                    surfaceTintColor: Colors.transparent,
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
    ref.watch(mainLayoutStateProvider);

    final MainLayoutNotifier mainLayoutNotifier = ref.read(mainLayoutStateProvider.notifier);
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
          
          Text(
            selectedForest.name=='' ? '선택된 포레스트 없음' : selectedForest.name, 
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