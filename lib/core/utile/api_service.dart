import 'package:dio/dio.dart';

class ApiService {
  final String baseurl = 'https://newsapi.org/v2/';
  final String apikey = 'eca54dab0b31453da7db351f501ba114';
  final Dio dio;

  ApiService({required this.dio});

  getnews({required String url}) async {
    var resultat = await dio.get('$baseurl$url&apikey=$apikey');

    return resultat.data;
  }
}
