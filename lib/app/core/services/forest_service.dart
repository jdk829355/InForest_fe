import 'package:grpc/grpc.dart';
import 'package:inforest/app/data/generated/forest_service.pbgrpc.dart'; // 생성된 스텁

class ForestService {
  late final ClientChannel _channel;
  late final ForestServiceClient _client; // .proto에 정의된 서비스 이름
  ForestServiceClient get client => _client;

  ForestService() {
    _channel = ClientChannel(
      'localhost', // gRPC 서버 주소
      port: 50051,
      options: const ChannelOptions(
        credentials: ChannelCredentials.insecure(), // 개발용
      ),
    );
    _client = ForestServiceClient(_channel);
    print("gRPC Service Initialized");
  }

  // Provider가 파기될 때 호출될 메서드
  void shutdown() async {
    print("Shutting down gRPC channel...");
    await _channel.shutdown();
  }
}