import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';
import 'package:huert_app/widgets/custom_app_bar.dart';


class CebollaScreen extends StatefulWidget {
  const CebollaScreen({super.key});

  @override
  State<CebollaScreen> createState() => _CebollaScreen();
}

class _CebollaScreen extends State<CebollaScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: 'Información',
       descripcion:'*Dificultad:* Fácil\n*Tipo de Siembra:* Semillero\nProfundidad de Siembra: 1 cm\n*Distancia Entre Plantas:* 10 a 15 cm\n*Luz Solar*: Pleno sol\n*Riego*: Regular\nTiempo *Cosecha*: 12 a 16 semanas (3 a 4 meses)',
       imagen: '',
       alineacion: TextAlign.left,
   ),
   HuertoInfo(
       titulo: 'Siembra',
       descripcion:'Siembra en semillero a 1 centímetro de profundidad.',
       imagen: ' ',
   ), 
  HuertoInfo(
       titulo: 'Transplante',
       descripcion:'Trasplanta las plántulas a la maceta o cama de cultivo cuando tengan el grosor de un lápiz delgado',
       imagen: '',
   ),
  HuertoInfo(
       titulo: '',
       descripcion:'Su fuerte olor natural ayuda a espantar plagas e insectos malos de tus otras plantas.',
       imagen: '',
   ), 
  HuertoInfo(
       titulo: '',
       descripcion:'Cuando el bulbo esté grande y las hojas comiencen a ponerse amarillas o doblarse, reduce el riego para la cosecha.',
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
      appBar: const CustomAppBar(title: 'Cebolla'),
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
