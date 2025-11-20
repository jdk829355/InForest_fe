import 'package:grpc/grpc.dart';
import 'package:inforest/app/core/services/auth_service.dart';
import 'package:inforest/app/core/services/forest_service.dart';
import 'package:inforest/app/data/generated/forest_service.pbgrpc.dart';

class ForestRepository {
  final ForestService _forestService;
  final AuthService _authService;

  ForestRepository(this._forestService, this._authService);

  // gRPC 인증 메타데이터 생성
  Future<CallOptions> _createAuthOptions() async {
    final session = _authService.currentSession;
    final accessToken = session?.accessToken;

    if (accessToken == null) {
      throw GrpcError.unauthenticated('No valid session found.');
    }

    // 2. 메타데이터에 토큰 추가
    return CallOptions(metadata: {
      'Authorization': 'Bearer $accessToken',
    });
  }

  Future<GetForestsByUserResponse> getForestsByUser(bool includeChildren) async {
    final request = GetForestsByUserRequest()..includeChildren = includeChildren;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.getForestsByUser(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<GetForestResponse> getForest(String forestId, bool includeChildren) async {
    final request = GetForestRequest()
      ..forestId = forestId
      ..includeChildren = includeChildren;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.getForest(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<Tree> getTree(String treeId, bool includeChildren) async {
    final request = GetTreeRequest()
      ..treeId = treeId
      ..includeChildren = includeChildren;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.getTree(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<Forest> createForest(String name, String description, String rootName, String rootUrl) async {
    final request = CreateForestRequest()
      ..name = name
      ..description = description;
    request.root = Tree()
      ..name = rootName
      ..url = rootUrl;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.createForest(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<CreateTreeResponse> createTree(String name, String url, String parentId) async {
    final request = CreateTreeRequest()
      ..id = ""
      ..name = name
      ..url = url
      ..parentId = parentId;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.createTree(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<Forest> updateForest(String forestId, String name, String description) async {
    final request = UpdateForestRequest()
      ..forestId = forestId
      ..name = name
      ..description = description;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.updateForest(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<Tree> updateTree(String treeId, String name, String url) async {
    final request = UpdateTreeRequest()
      ..treeId = treeId
      ..name = name
      ..url = url;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.updateTree(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<DeleteForestResponse> deleteForest(String forestId) async {
    final request = DeleteForestRequest()..forestId = forestId;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.deleteForest(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<DeleteTreeResponse> deleteTree(String treeId, bool cascade) async {
    final request = DeleteTreeRequest()
      ..treeId = treeId
      ..cascade = cascade;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.deleteTree(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<UpdateMemoResponse> updateMemo(Memo memo, bool force) async {
    final request = UpdateMemoRequest()
      ..memo = memo
      ..force = force;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.updateMemo(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Future<Memo> getMemo(String treeId) async {
    final request = GetMemoRequest()..treeId = treeId;
    final options = await _createAuthOptions();
    try {
      final response = await _forestService.client.getMemo(request, options: options);
      return response;
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

  Stream<GetSummaryResponse> getSummary(String treeId) async* {
    final request = GetSummaryRequest()..treeId = treeId;
    final options = await _createAuthOptions();
    try {
      final stream = _forestService.client.getSummary(request, options: options);
      await for (final response in stream) {
        yield response;
      }
    } catch (e) {
      print("gRPC Error: $e");
      rethrow;
    }
  }

}