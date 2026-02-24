import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:localization/feature/data/homerepo/homerepo.dart';
import 'package:localization/feature/data/model/model_newsapi/article.dart';
import 'package:localization/feature/data/model/model_newsapi/model_newsapi.dart';

part 'newsapi_cubit_state.dart';

class NewsapiCubitCubit extends Cubit<NewsapiCubitState> {
  final Homerepo homerepo;
  NewsapiCubitCubit({required this.homerepo}) : super(NewsapiCubitInitial());

  Future<void> getnewsapi() async {
    emit(NewsapiCubitloading());
    var resultat = await homerepo.getnewsapi();

    resultat.fold(
      (failure) {
        emit(NewsapiCubitfailure(messageerror: failure.error.toString()));
      },
      (newsapi) {
        // print(newsapi.first.articles?.first.urlToImage);
        emit(NewsapiCubitsucces(list: newsapi));
      },
    );
  }
}
