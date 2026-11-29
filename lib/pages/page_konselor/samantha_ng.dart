import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class SamanthaNg extends StatelessWidget {
  const SamanthaNg({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8EEFC),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xFF4A6659),
        elevation: 1,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          'Profil Konselor',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(child: Text('Ini profil samantha')),
    );
  }
}
