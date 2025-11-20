import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inforest/app/core/models/forest.dart';


class MainLayoutState {
  final String selectedForestId;
  final List<Forest> forestList;
  MainLayoutState({this.selectedForestId = '', this.forestList = const []});

  MainLayoutState copyWith({String? selectedForestId, List<Forest>? forestList}) {
    return MainLayoutState(
      selectedForestId: selectedForestId ?? this.selectedForestId,
      forestList: forestList ?? this.forestList,
    );
  }
}

class HomeStateNotifier extends Notifier<MainLayoutState> {
  @override
  MainLayoutState build() {
    return MainLayoutState();
  }

  void setSelectedId(String selectedForestId) {
    state = state.copyWith(selectedForestId: selectedForestId);
  }

  void setForestList(List<Forest> forestList) {
    state = state.copyWith(forestList: forestList);
  }

  void appendForest(Forest forest) {
    final updatedList = [...state.forestList, forest];
    state = state.copyWith(forestList: updatedList);
  }
}

final mainLayoutStateProvider = NotifierProvider<HomeStateNotifier, MainLayoutState>(() {
  return HomeStateNotifier();
});