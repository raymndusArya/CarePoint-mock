import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CherylTan extends StatelessWidget {
  const CherylTan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8EEFC),
      appBar: AppBar(
        backgroundColor: Color(0xFF4A6659),
        elevation: 0,
        centerTitle: true,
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
    );
  }
}
