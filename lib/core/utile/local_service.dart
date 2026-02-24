import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:localization/core/utile/api_service.dart';
import 'package:localization/feature/data/homerepo/home_repo_imp.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<ApiService>(ApiService(dio: Dio()));
  getIt.registerSingleton<HomeRepoImp>(
    HomeRepoImp(apiService: ApiService(dio: Dio())),
  );
}
