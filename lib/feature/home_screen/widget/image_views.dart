import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localization/core/utile/text_style.dart';
import 'package:localization/feature/data/model/model_newsapi/model_newsapi.dart';

import 'package:localization/feature/home_screen/manager/cubit/newsapi_cubit_cubit.dart';

class ImageViews extends StatefulWidget {
  const ImageViews({super.key});

  @override
  State<ImageViews> createState() => _ImageViewsState();
}

class _ImageViewsState extends State<ImageViews> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<NewsapiCubitCubit>().getnewsapi();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsapiCubitCubit, NewsapiCubitState>(
      builder: (contextn, state) {
        if (state is NewsapiCubitfailure) {
          return Text(state.messageerror);
        } else if (state is NewsapiCubitsucces) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: (state.list.first.urlToImage).toString(),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
              ),
              SizedBox(height: 10),
              Text(
                (state.list.first.title).toString(),
                style: TextStylee.textbodyblack,
              ),
              SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    '${state.list.first.author} -',
                    style: TextStylee.textbodygrey,
                  ),
                  Text(
                    ' ${state.list.first.publishedAt}',
                    style: TextStylee.textbodygrey,
                  ),
                ],
              ),
            ],
          );
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
