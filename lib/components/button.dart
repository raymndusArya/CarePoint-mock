import 'package:flutter/material.dart';
import 'package:carepoint/models/button_models.dart';

class Button extends StatelessWidget {
  final String myText;
  final VoidCallback onPressed;
  final Color color;
  final Color textColor;
  final double width;
  final double height;
  final Widget? leading; // ikon/logo di kiri teks (opsional)

  const Button({
    super.key,
    required this.myText,
    required this.onPressed,
    this.color = ButtonDefaults.color,
    this.textColor = ButtonDefaults.textColor,
    this.width = ButtonDefaults.width,
    this.height = ButtonDefaults.height,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ButtonDefaults.radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ButtonDefaults.radius),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 8),
            ],
            Text(
              myText,
              style: TextStyle(
                fontFamily: ButtonDefaults.fontFamily,
                fontSize: ButtonDefaults.fontSize,
                fontWeight: ButtonDefaults.fontWeight,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}