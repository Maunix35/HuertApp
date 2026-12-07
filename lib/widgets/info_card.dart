import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_text_styles.dart';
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
    final tieneTitulo = info.titulo.trim().isNotEmpty;
    final tieneDescripcion = info.descripcion.trim().isNotEmpty;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: accentColor.withValues(alpha: 0.4)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (tieneTitulo)
                  Text(
                    info.titulo.trim(),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.titulo.copyWith(color: accentColor),
                  ),
                if (tieneTitulo || tieneDescripcion)
                  IconButton(
                    icon: Icon(Icons.volume_up, color: accentColor),
                    iconSize: 40,     
                    tooltip: 'Escuchar',
                    onPressed: () {
                      final partes = [info.titulo.trim(), info.descripcion.trim()]
                          .where((t) => t.isNotEmpty)
                          .toList();
                      TtsService.speak(partes.join('. '));
                    },
                  ),
                if (tieneDescripcion) ...[
                  const SizedBox(height: 16),
                  Text(
                    info.descripcion,
                    textAlign: TextAlign.justify,
                    style: AppTextStyles.descripcion,
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  height: 180,
                  child: info.imagen.isEmpty
                      ? const Icon(Icons.image_not_supported,
                          size: 80, color: Colors.grey)
                      : Image.asset(
                          info.imagen,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Icon(
                              Icons.image_not_supported,
                              size: 80,
                              color: Colors.grey),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}