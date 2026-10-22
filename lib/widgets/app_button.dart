import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_text_styles.dart';


class AppButton extends StatelessWidget {
  final String emoji;
  final String text;
  final Color color;
  final VoidCallback onPressed;

  const AppButton({
    super.key,
    required this.emoji,
    required this.text,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(
      //child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 3,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //const SizedBox(height: 4),
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 4),
            Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextStyles.boton,
            ),
          ],
        ),
      //),
    );
  }
}