import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';
import 'package:huert_app/widgets/custom_app_bar.dart';

class RabanoScreen extends StatefulWidget {
  const RabanoScreen({super.key});

  @override
  State<RabanoScreen> createState() => _RabanoScreen();
}

class _RabanoScreen extends State<RabanoScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: 'Información',
       descripcion:'*Dificultad*: Muy fácil\n*Tipo de Siembra*: Siembra directa\n*Profundidad de Siembra*: 1.5 a 2 cm\n*Distancia Entre Plantas*: 10 cm\n*Luz Solar*: Sol directo o media sombra\n*Riego*: Constante y frecuente\n*Tiempo Cosecha*: 3 a 5 semanas (20 a 35 días)',
       imagen: '',
   ),
   HuertoInfo(
       titulo: 'Siembra',
       descripcion:'Haz un pequeño surco o huequito en la tierra de un centímetro y medio de profundidad.',
       imagen: ' ',
   ), 
  HuertoInfo(
       titulo: '',
       descripcion:'Coloca las semillas separadas a 10 centímetros unas de otras.',
       imagen: '',
   ),
  HuertoInfo(
       titulo: '',
       descripcion:'Cubre las semillas con tierra suelta y presiona despacito con la yema de los dedos y riega de inmediato con una regadera de manera suave',
       imagen: '',
   ), 
  HuertoInfo(
       titulo: '',
       descripcion:'Mantén la tierra siempre húmeda. Si la tierra se seca, los rábanos se vuelven muy picantes y duros.',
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
      appBar: const CustomAppBar(title: 'Rabano'), 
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
