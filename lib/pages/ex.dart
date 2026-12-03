import 'package:flutter/material.dart';

class ExPage extends StatelessWidget {
  const ExPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ex'),
      ),
      body: Column(
        children: [
          Text('Tes'),
        ],
      ),
    );
  }
}