import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:localization/core/utile/api_service.dart';
import 'package:localization/core/utile/app_router.dart';
import 'package:localization/core/utile/local_service.dart';
import 'package:localization/feature/data/homerepo/home_repo_imp.dart';
import 'package:localization/generated/codegen_loader.g.dart';

void main() async {
  setup();
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  /*
  final apiService = ApiService(dio: Dio());
  final repo = HomeRepoImp(apiService: apiService);
  final result = await repo.getnewsapi();
  result.fold(
    (failure) {
      print("ERROR: ${failure.error}");
    },
    (news) {
      print("SUCCESS ✅");
      print(news.toString());
    },
  );
  */
  runApp(
    EasyLocalization(
      assetLoader: CodegenLoader(),
      supportedLocales: [Locale('ar'), Locale('en')],
      path:
          'assets/translations', // <-- change the path of the translation files
      fallbackLocale: Locale('ar'),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: AppRouter.router,
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: .fromSeed(seedColor: Colors.deepPurple),
          ),
        );
      },
    );
  }
}
