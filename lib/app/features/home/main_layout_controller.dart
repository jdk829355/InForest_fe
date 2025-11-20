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

class MainLayoutNotifier extends Notifier<MainLayoutState> {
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

  List<Forest> getForestList(){
    return state.forestList;
  }
  Forest getSelectedForest() {
    try {
      return state.forestList.firstWhere((forest) => forest.id == state.selectedForestId);
    } catch (e) {
      return Forest(id: '', name: '', depth: 0, numTrees: 0);
    }
  }
}

final mainLayoutStateProvider = NotifierProvider<MainLayoutNotifier, MainLayoutState>(() {
  return MainLayoutNotifier();
});