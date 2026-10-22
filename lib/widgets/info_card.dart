import 'package:flutter/material.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/styles/tts_service.dart';
class InfoCard extends StatelessWidget {
  final HuertoInfo info;
  final Color accentColor;

  const InfoCard({
    super.key,
    required this.info,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: accentColor.withValues(alpha: 0.4)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              info.titulo,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: accentColor,
              ),
            ),
             IconButton(
                  icon: Icon(Icons.volume_up, color: accentColor),
                  onPressed: () {
                    TtsService.speak('${info.titulo}. ${info.descripcion}');
                  },
                ),
            const SizedBox(height: 16),
            Text(
              info.descripcion,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            Image.asset(
              info.imagen,
              height: 320,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}