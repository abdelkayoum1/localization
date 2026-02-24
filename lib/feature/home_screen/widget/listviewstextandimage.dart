import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localization/feature/data/model/model_newsapi/article.dart';
import 'package:localization/feature/data/model/model_newsapi/model_newsapi.dart';
import 'package:localization/feature/home_screen/manager/cubit/newsapi_cubit_cubit.dart';

import 'package:localization/feature/home_screen/widget/text_and_image.dart';

class Listviewstextandimage extends StatelessWidget {
  final List<Article> news;
  const Listviewstextandimage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    // ModelNewsapi news = ModelNewsapi();
    return ListView.builder(
      itemCount: news.length,
      itemBuilder: (context, index) {
        return Textandimage(news: news[index]);
      },
    );
  }
}
