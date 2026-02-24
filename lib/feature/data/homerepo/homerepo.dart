import 'package:dartz/dartz.dart';
import 'package:localization/core/error/failure.dart';
import 'package:localization/feature/data/model/model_newsapi/article.dart';
import 'package:localization/feature/data/model/model_newsapi/model_newsapi.dart';

abstract class Homerepo {
  Future<Either<Failure, List<Article>>> getnewsapi();
}
