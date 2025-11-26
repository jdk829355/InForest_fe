import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inforest/app/core/widgets/forest_detail.dart';


class HomeView extends ConsumerWidget {
  final String? initialForestId;

  const HomeView({super.key, this.initialForestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  
    return ForestDetailView(forestId: initialForestId);
  }
}