import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:localization/core/utile/app_router.dart';

import 'package:localization/core/utile/text_style.dart';
import 'package:localization/feature/data/model/model_newsapi/model_newsapi.dart';
import 'package:localization/feature/home_screen/manager/cubit/newsapi_cubit_cubit.dart';

import 'package:localization/feature/home_screen/widget/home_screnn_list_item.dart';
import 'package:localization/feature/home_screen/widget/image_views.dart';
import 'package:localization/feature/home_screen/widget/listviewstextandimage.dart';

class HomeScrenn extends StatelessWidget {
  const HomeScrenn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 165, 177, 186),
        title: Text('Explore', style: TextStylee.appbarblack),
        actions: [
          IconButton(
            onPressed: () {
              GoRouter.of(context).push(AppRouter.searchscreen);
            },
            icon: Icon(Icons.search, size: 30),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 10.0, left: 20, right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeScrennlistitem(),
            SizedBox(height: 10),
            ImageViews(),
            SizedBox(height: 30),
            Expanded(
              child: BlocBuilder<NewsapiCubitCubit, NewsapiCubitState>(
                builder: (context, state) {
                  if (state is NewsapiCubitsucces) {
                    return Listviewstextandimage(news: state.list);
                  } else {
                    return Text('data');
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
