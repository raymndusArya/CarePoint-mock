import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carepoint/components/button.dart';
import 'package:carepoint/controller/searching_controller.dart';

class SearchingPage extends StatelessWidget {
  SearchingPage({super.key});

  final controller = Get.put(SearchingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE9EEFB),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              // Konten tengah mengisi sisa ruang
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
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
                      ],
                    ),
                  ),
                ),
              ),

              // Tombol selalu di bawah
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
    );
  }
}