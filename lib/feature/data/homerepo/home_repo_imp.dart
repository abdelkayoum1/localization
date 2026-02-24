import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:localization/core/error/failure.dart';
import 'package:localization/core/utile/api_service.dart';
import 'package:localization/feature/data/homerepo/homerepo.dart';
import 'package:localization/feature/data/model/model_newsapi/article.dart';

import 'package:localization/feature/data/model/model_newsapi/model_newsapi.dart';

class HomeRepoImp implements Homerepo {
  final ApiService apiService;

  HomeRepoImp({required this.apiService});
  @override
  Future<Either<Failure, List<Article>>> getnewsapi() async {
    try {
      var resultat = await apiService.getnews(
        url:
            'everything?q=business&from=2026-02-10&to=2026-02-21&sortBy=popularity&language=ar',
      );
      print(resultat);
      final response = ModelNewsapi.fromJson(resultat);
      // print(news.length);
      // print(news.first.articles?.first.urlToImage);

      return Right(response.articles ?? []);
    } catch (e) {
      if (e is DioException) {
        return Left(FailureServer(error: e.message));
      }
      return Left(FailureServer(error: e.toString()));
    }
  }
}
