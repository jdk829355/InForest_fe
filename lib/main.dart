import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// [Import] 이전에 정의한 파일들 경로에 맞춰 수정하세요.
import 'package:inforest/app/providers/local_provider.dart'; // sharedPreferencesProvider가 있는 곳
import 'package:inforest/app/routing/app_router.dart'; // routerProvider가 있는 곳
import 'package:inforest/app/core/utils/themes.dart'; // AppColors가 있는 곳

void main() async {
  // 1. 플러터 엔진 초기화 (비동기 작업을 위해 필수)
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  // 2. Supabase 초기화
  // 프로젝트 설정 -> API 설정에서 URL과 Anon Key를 복사해 넣으세요.
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL'] ?? '',
    anonKey: dotenv.env['SUPABASE_ANON_KEY'] ?? '',
  );

  // 3. SharedPreferences 미리 로드
  // 앱이 켜지고 나서 로딩하면 깜빡임이 생길 수 있으므로, 여기서 미리 로드합니다.
  await Supabase.instance.client.auth.signOut(); // Supabase 클라이언트 초기화
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear(); // 기존 데이터 초기화 (테스트 용도)

  runApp(
    // 4. ProviderScope로 앱 감싸기
    ProviderScope(
      // [핵심] 미리 로드한 prefs 인스턴스를 Provider에 주입(Override)합니다.
      // 이제 앱 어디서든 ref.watch(sharedPreferencesProvider)를 하면
      // 기다리지 않고 바로 사용할 수 있습니다.
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 5. 라우터 프로바이더 감시
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'InForest',
      debugShowCheckedModeBanner: false,
      
      // [테마 설정] 이전에 정의한 AppColors 활용
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        primaryColor: AppColors.darkGreen,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.darkGreen,
          primary: AppColors.darkGreen,
          surface: Colors.white,
        ),
        // 폰트 설정 (Pretendard 등 로컬 폰트가 있다면 여기에 적용)
        fontFamily: 'Pretendard', 
        
        // 버튼 기본 스타일 등 전역 테마 설정
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.darkGreen,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),

      // 6. GoRouter 연결
      routerConfig: router,
    );
  }
}