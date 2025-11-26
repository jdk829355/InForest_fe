import 'package:flutter_riverpod/legacy.dart';

import 'core_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inforest/app/data/repositories/auth_repository.dart';
import 'package:inforest/app/data/repositories/forest_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(authServiceProvider));
});

final forestRepositoryProvider = Provider<ForestRepository>((ref) {
  return ForestRepository(ref.watch(forestServiceProvider), ref.watch(authServiceProvider));
});

final fullScreenProvider = StateProvider<bool>((ref) => false);
final forestRefreshProvider = StateProvider<int>((ref) => 0);
