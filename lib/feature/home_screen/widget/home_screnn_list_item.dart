import 'package:flutter/material.dart';
import 'package:localization/feature/home_screen/views/views_model/home_screen_model.dart';

class HomeScrennlistitem extends StatelessWidget {
  const HomeScrennlistitem({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * .05,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.all(3),
            width: 100,
            height: 38,

            alignment: Alignment.center,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
              border: Border.all(
                color: const Color.fromARGB(255, 30, 29, 29),
                width: 0.7,
              ),
            ),
            child: Text(list[index].title),
          );
        },
      ),
    );
  }
}
