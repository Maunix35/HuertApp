import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';
import 'package:huert_app/widgets/custom_app_bar.dart';

class Ajoscreen extends StatefulWidget {
  const Ajoscreen({super.key});

  @override
  State<Ajoscreen> createState() => _Ajoscreen();
}

class _Ajoscreen extends State<Ajoscreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: 'Información',
       descripcion:'*Dificultad:* Fácil\n*Tipo de Siembra:* Siembra directa por dientes\n*Profundidad de Siembra:* 2 a 4 cm\n*Distancia Entre Plantas:* 10 a 15 cm\n*Luz Solar:* Pleno sol\n*Riego:* Escaso a moderado\n*Tiempo Cosecha:* 5 a 7 meses',
       imagen: '',
       alineacion: TextAlign.left,
   ),
   HuertoInfo(
       titulo: 'Siembra',
       descripcion:'Separa una cabeza de ajo en dientes individuales sin quitarles la cáscara delgada.',
       imagen: ' ',
   ), 
  HuertoInfo(
       titulo: '',
       descripcion:'Clava cada diente en la tierra a 3 centímetros de profundidad, con la parte puntiaguda hacia arriba.',
       imagen: '',
   ),
  HuertoInfo(
       titulo: '',
       descripcion:'Cubre con tierra suave y da un primer riego ligero.',
       imagen: '',
   ), 
  HuertoInfo(
       titulo: 'Cosecha',
       descripcion:'Se cosecha en 5 a 7 meses cuando sus hojas se sequen.',
       imagen: '',
   ),
   HuertoInfo(
       titulo: '',
       descripcion:'Es un potente protector natural contra plagas.',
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
      appBar: const CustomAppBar(title: 'Ajo'),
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
