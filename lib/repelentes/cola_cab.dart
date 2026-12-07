import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class ColaCabScreen extends StatefulWidget {
  const ColaCabScreen({super.key});

  @override
  State<ColaCabScreen> createState() => _ColaCabScreen();
}

class _ColaCabScreen extends State<ColaCabScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
    titulo: 'Cocción de Cola de Caballo',
    descripcion:'Es un funjicida preventivo y curativo contra hongos (oídio, mildiu y manchas de humedad)',
    imagen: '',
  ),
  HuertoInfo(
    titulo: 'Ingredientes',
    descripcion:'100 gramos de cola de caballo fresca (o 15 gramos seca)',
    imagen: '',
  ),
  HuertoInfo(
    titulo: 'Preparación',
    descripcion:'En un litro de agua dejala reposar 24 horas, posteriormente hierve a fuego lento 20 minutos, cuela, diluye un cuarto de mezcla en tres cuartos de agua y pulveriza',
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
      appBar: AppBar(
        backgroundColor: greenapp,
        elevation: 2,
        centerTitle: true,
        leading: IconButton(
          icon: Image.asset('assets/images/volver.png'),
          onPressed: () => Navigator.pop(context),
          ),  
        title: const Text(
          'Cola de Caballo',
          style: AppTextStyles.appBarTitle,
        ),
      ), 
      body: Column(
        children:[
          const SizedBox(height: 40),
          SizedBox(
            height: 600,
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
