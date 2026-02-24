import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:localization/core/utile/api_service.dart';
import 'package:localization/core/utile/local_service.dart';
import 'package:localization/feature/data/homerepo/home_repo_imp.dart';
import 'package:localization/feature/data/model/model_newsapi/model_newsapi.dart';
import 'package:localization/feature/home_screen/home_screnn.dart';
import 'package:localization/feature/home_screen/manager/cubit/newsapi_cubit_cubit.dart';
import 'package:localization/feature/home_screen/search_screen.dart';
import 'package:localization/feature/home_screen/widget/article.dart';
import 'package:localization/feature/home_screen/widget/search_views_item.dart';

abstract class AppRouter {
  static const homeScrenne = '/';
  static const searchscreen = '/searchscreen';
  static const searchscrennitem = '/SearchScreenitem';
  static const article = '/article';
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: homeScrenne,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              NewsapiCubitCubit(homerepo: getIt.get<HomeRepoImp>()),
          child: HomeScrenn(),
        ),
      ),

      GoRoute(path: searchscreen, builder: (context, state) => SearchScreen()),

      GoRoute(
        path: searchscrennitem,
        builder: (context, state) => SearchViewsItem(),
      ),

      GoRoute(path: article, builder: (context, state) => Article()),
    ],
  );
}
