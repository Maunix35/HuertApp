import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';

class ChileScreen extends StatefulWidget {
  const ChileScreen({super.key});

  @override
  State<ChileScreen> createState() => _ChileScreen();
}

class _ChileScreen extends State<ChileScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

 final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: 'Información',
       descripcion:'Dificultad: Media\nTipo Siembra: Semillero y Directo\nProfundidad Siembra: 0.5 cm\nDistancia EntrePlantas: 30 a 40 cm\nLuz Solar: Pleno sol y ambiente cálido\nRiego: Regular sin encharcar\nTiempo Cosecha: 12 a 16 semanas (85 a 120 días)',
       imagen: '',
   ),
    HuertoInfo(
       titulo: 'Siembra',
       descripcion:'Siembra 2 o 3 semillas en cada vasito de germinación a medio centímetro de hondo.',
       imagen: '',
   ), 
    HuertoInfo(
       titulo: '',
       descripcion:'Mantén la tierra tibia y fresca. El chile puede tardar hasta 2 semanas en asomar sus primeras hojitas.',
       imagen: '',
   ), 
    HuertoInfo(
       titulo: 'Transplante',
       descripcion:'Trasplanta a una maceta amplia cuando la plantita tenga de 4 a 6 hojas bien formadas.',
       imagen: '',
   ), 
    HuertoInfo(
       titulo: '',
       descripcion:'',
       imagen: 'Presiona suavemente la tierra alrededor del tallo al trasplantar y riega de inmediato.',
   ), 
   HuertoInfo(
       titulo: '',
       descripcion:'Añade un poco de composta alrededor del tallo una vez al mes.',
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
          'Chile Jalapeño',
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