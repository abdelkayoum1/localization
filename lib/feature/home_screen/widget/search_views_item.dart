import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localization/core/utile/text_style.dart';
import 'package:localization/feature/data/model/model_newsapi/model_newsapi.dart';
import 'package:localization/feature/home_screen/manager/cubit/newsapi_cubit_cubit.dart';

import 'package:localization/feature/home_screen/widget/listviewstextandimage.dart';

class SearchViewsItem extends StatelessWidget {
  const SearchViewsItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search Resultat', style: TextStylee.textbodyblack),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 10.0,
              ),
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
          ),
        ],
      ),
    );
  }
}
