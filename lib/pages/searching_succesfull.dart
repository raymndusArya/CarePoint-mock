import 'package:flutter/material.dart';
import 'package:carepoint/models/conselor_models.dart';
import 'package:get/get.dart';

class SearchingSuccesfull extends StatelessWidget {
  SearchingSuccesfull({super.key});
  final CounselorModels counselor = Get.arguments as CounselorModels? ?? dummyCounselors.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE9EEFB),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'lib/assets/gif/search_succesfull.gif',
                          width: 300,
                          fit: BoxFit.contain,
                        ),
                        SizedBox(height: 24),

                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Color(0xFF4A6659),
                              width: 2,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.grey.shade300,
                            foregroundImage: NetworkImage(counselor.imageUrl),
                            child: Icon(
                              Icons.person,
                              size: 50,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        SizedBox(height: 48),
                        Text(
                          "Partner ditemukan!",
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Kamu telah terhubung dengan\nseseorang yang siap mendengarkan",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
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
