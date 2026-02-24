import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:localization/core/utile/app_router.dart';
import 'package:localization/core/utile/text_style.dart';
import 'package:localization/feature/data/model/model_newsapi/article.dart';
import 'package:localization/feature/data/model/model_newsapi/model_newsapi.dart';

class Textandimage extends StatelessWidget {
  final Article news;
  const Textandimage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            GoRouter.of(context).push(AppRouter.article);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 30.0),
                      child: Container(
                        // color: Colors.red,
                        width: 350,
                        child: Text(
                          news.title.toString(),
                          textAlign: TextAlign.start,
                          style: TextStylee.textbodyblack,
                          maxLines: 2,
                          //overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),

                    Row(
                      children: [
                        Text(
                          '${news.author} -',
                          style: TextStylee.textbodygrey,
                        ),
                        Text(
                          (news.publishedAt).toString(),
                          style: TextStylee.textbodygrey,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    fit: BoxFit.fill,
                    width: 100,
                    height: 90,
                    imageUrl: (news.urlToImage).toString(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
