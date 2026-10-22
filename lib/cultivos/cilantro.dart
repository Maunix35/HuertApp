import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';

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
       descripcion:'Dificultad: Fácil\nTipo de Siembra: Siembra directa\nProfundidad de Siembra: 0.5 a 1 cm\nDistancia Entre Plantas: 15 a 20 cm\nLuz Solar: Sol directo o sombra parcial\nRiego: Regular Suave\nTiempo Cosecha: 3¿4 a 6 semanas (20 a 35 días)',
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
          'Cilantro',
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
