import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inforest/app/core/models/forest.dart';
import 'package:inforest/app/data/repositories/forest_repository.dart';
import 'package:inforest/app/features/home/main_layout_controller.dart';

import 'package:inforest/app/core/utils/themes.dart';
import 'package:inforest/app/providers/repository_providers.dart';

class MainLayout extends ConsumerStatefulWidget {
  /// ShellRoute를 통해 전달되는 하위 페이지 위젯
  final Widget child;

  const MainLayout({
    super.key,
    required this.child,
  });

  @override
  ConsumerState<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends ConsumerState<MainLayout> {
  // 사이드바 표시 상태 관리
  bool _isSidebarOpen = true;

  @override
  void initState() {
    super.initState();
    // [수정] build 메서드 내부가 아닌 initState에서 데이터 로드
    // 화면이 처음 그려진 후 실행되도록 addPostFrameCallback 사용
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadForests();
    });
  }

  void _loadForests() {
    final mainLayoutNotifier = ref.read(mainLayoutStateProvider.notifier);
    final ForestRepository forestRepository = ref.read(forestRepositoryProvider);

    forestRepository.getForestsByUser(false).then((forests) {
      final List<Forest> fList = [];
      for (var forest in forests.forests) {
        fList.add(
          Forest(
            id: forest.id,
            name: forest.name,
            depth: forest.depth,
            numTrees: forest.totalTrees,
          )
        );
      }
      mainLayoutNotifier.setForestList(fList);
    });
  }

  void _toggleSidebar() {
    setState(() {
      _isSidebarOpen = !_isSidebarOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    _loadForests();
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          // 1. 좌측 사이드바
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            width: _isSidebarOpen ? 260 : 0,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              child: SizedBox(
                width: 260,
                child: const _Sidebar(),
              ),
            ),
          ),

          if (_isSidebarOpen) Container(width: 1, color: AppColors.lineGray),

          // 2. 우측 메인 영역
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

// ... _Sidebar, _SidebarItem 코드는 기존과 동일하므로 생략 ...
// ... (아래쪽에 작성하신 _Sidebar 관련 코드는 그대로 두시면 됩니다) ...

class _Sidebar extends ConsumerWidget {
  const _Sidebar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Sidebar는 이미 ref.watch를 잘 사용하고 있습니다.
    final mainLayoutNotifier = ref.read(mainLayoutStateProvider.notifier);
    final mainLayoutState = ref.watch(mainLayoutStateProvider); // 상태 구독 중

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
                onPressed: () {},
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
                  title: forest.name,
                  subtitle: '트리 ${forest.numTrees}개 · 깊이 ${forest.depth}',
                  // [참고] mainLayoutState를 구독하고 있으므로 selectedId 변경 시 리빌드됨
                  isSelected: forest.id == mainLayoutState.selectedForestId, 
                  id: forest.id,
                );
              }
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends ConsumerWidget {
  final String title;
  final String subtitle;
  final bool isSelected;
  final String id;

  const _SidebarItem({
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.id,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mainLayoutNotifier = ref.read(mainLayoutStateProvider.notifier);
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE6E6E6) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: () {
          // 클릭 시 상태 업데이트 -> Provider 알림 발생 -> watch 중인 TopBar 리빌드
          mainLayoutNotifier.setSelectedId(id);
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                CupertinoIcons.arrow_branch,
                size: 18,
                color: Colors.grey[600],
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
                        decoration: TextDecoration.none,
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
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ],
                ),
              ),
            ],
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