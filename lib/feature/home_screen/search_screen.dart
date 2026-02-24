import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:localization/core/utile/app_router.dart';
import 'package:localization/core/utile/text_style.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 20.0, right: 20, left: 20),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromARGB(255, 211, 211, 211),
                  ),
                  child: TextField(
                    onSubmitted: (value) {},
                    decoration: InputDecoration(
                      hintText: 'search',

                      prefixIcon: Icon(Icons.search),
                      suffixIcon: Icon(Icons.close),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 5),
              GestureDetector(
                onTap: () {
                  // GoRouter.of(context).push(AppRouter.searchscrennitem);
                },
                child: Text(
                  'cancel',
                  style: TextStylee.textbodygrey.copyWith(
                    color: Colors.blueAccent,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
