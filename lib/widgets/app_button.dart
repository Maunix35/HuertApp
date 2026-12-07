import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:auto_size_text/auto_size_text.dart';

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
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 4),
            SizedBox(
               width: double.infinity,
               child: AutoSizeText(
                    text,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    minFontSize: 12,
                    wrapWords: false,
                    style: AppTextStyles.boton,
               ),
           ),
           // Text(
             // text,
              //textAlign: TextAlign.center,
              //style: AppTextStyles.boton,
           // ),
          ],
        ),
    );
  }
}