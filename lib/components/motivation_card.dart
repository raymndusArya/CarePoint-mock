import 'package:flutter/material.dart';

class MotivationCard extends StatelessWidget {
  final String text;
  final String title;

  const MotivationCard({
    super.key,
    required this.text,
    this.title = "Today's Motivation",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Color(0xFF4A6659), // Warna hijau
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.format_quote_rounded,
                color: Colors.white,
                size: 28,
              ),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            text,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 15,
              fontStyle: FontStyle.italic,
              height: 1.4,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16),
          Container(width: 80, height: 1, color: Colors.white38),
        ],
      ),
    );
  }
}
