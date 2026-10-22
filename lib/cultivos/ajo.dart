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
       descripcion:'Dificultad: Fácil\nTipo de Siembra: Siembra directa por dientes\nProfundidad de Siembra: 2 a 4 cm\nDistancia Entre Plantas: 10 a 15 cmnLuz Solar: Pleno sol\nRiego: Escaso a moderado\nTiempo Cosecha: 5 a 7 meses',
       imagen: '',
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
          'Ajo*/',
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
