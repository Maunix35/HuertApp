import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';
import 'package:huert_app/widgets/custom_app_bar.dart'; 
class CilantroScreen extends StatefulWidget {
  const CilantroScreen({super.key});

  @override
  State<CilantroScreen> createState() => _CilantroScreen();
}

class _CilantroScreen extends State<CilantroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: 'Información',
       descripcion:'*Dificultad:* Fácil\n*Tipo de Siembra:* Siembra directa\n*Profundidad de Siembra:* 0.5 a 1 cm\n*Distancia Entre Plantas:* 15 a 20 cm\n*Luz Solar:* Sol directo o sombra parcial\n*Riego:* Regular Suave\n*Tiempo Cosecha:* 3¿4 a 6 semanas (20 a 35 días)',
       imagen: '',
   ),
   HuertoInfo(
       titulo: 'Siembra',
       descripcion:'Esparce las semillas de cilantro sobre la superficie de la tierra con una separación de 10 centímetros.',
       imagen: ' ',
   ), 
  HuertoInfo(
       titulo: '',
       descripcion:'Cubre con una capa delgada de tierra o composta de un centímetro.',
       imagen: '',
   ),
  HuertoInfo(
       titulo: '',
       descripcion:'Riega suavemente para no mover las semillas de su lugar.',
       imagen: '',
   ), 
  HuertoInfo(
       titulo: '',
       descripcion:'En una a dos semanas verás brotar las primeras ramitas verdes.',
       imagen: '',
   ),
  ];
  @override
  void dispose() {
    TtsService.stop();
    _pageController.dispose();
    super.dispose();
  } 
  @override
   Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Cilantro'),
      body: Column(
        children:[
          const SizedBox(height: 16),
          Expanded(
            child: PageView.builder(
                controller: _pageController,
                itemCount: _textos.length,
                onPageChanged: (index) {
                   TtsService.stop();
                   setState(() => _currentPage = index);
               },
               itemBuilder: (context, index){
                return InfoCard(
                    info: _textos[index],
                    accentColor: greenapp,
                );
               },
            ),
          ),
          const SizedBox(height: 16),
          CarouselDots(
               itemCount: _textos.length,
               currentPage: _currentPage,
               activeColor: greenapp,
          ),
        ]
      )
    ); 
  }
}  
