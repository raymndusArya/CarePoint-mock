import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carepoint/components/button.dart';
import 'package:carepoint/routes.dart';
import 'package:carepoint/menu/chat_menu.dart';

class SearchingPage extends StatelessWidget {
  const SearchingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9EEFB),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'lib/assets/gif/searching.gif',
                  width: 300,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 48),
                Text(
                  "Searching for partner",
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Kami sedang menganalisis kebutuhanmu untuk\nmencocokkan dengan partner terbaik.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontWeight: FontWeight.w200,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 50),
                Button(
                  myText: "Cancel Searching",
                  onPressed: () {
                    Get.back();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
