import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'main_layout_controller.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    return const CupertinoPageScaffold(
      child: Center(
        child: Text('선택된 페이지가 없습니다. 사이드바에서 항목을 선택하세요.'),
      ),
    );
  }
}