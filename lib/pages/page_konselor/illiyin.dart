import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Illiyin extends StatelessWidget {
  const Illiyin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8EEFC),
      appBar: AppBar(
        backgroundColor: Color(0xFF4A6659),
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
          ), // <-- Warna putih di sini
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: Text(
          'Profil Konselor',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'PlusJakartaSans',
            fontSize: 18,
          ),
        ),
      ),
      body: Center(child: Text('Ini profil iliyin')),
    );
  }
}
