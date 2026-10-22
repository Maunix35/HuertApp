import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';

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
       descripcion:'Dificultad: Fácil\nTipo de Siembra: Semillero\nProfundidad de Siembra: 1 cm\nDistancia Entre Plantas: 10 a 15 cm\nLuz Solar: Pleno sol\nRiego: Regular\nTiempo Cosecha: 12 a 16 semanas (3 a 4 meses)',
       imagen: '',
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
          'Cebolla',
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
