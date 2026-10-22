import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';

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
       descripcion:'Dificultad: Muy fácil\nTipo de Siembra: Siembra directa\nProfundidad de Siembra: 1.5 a 2 cm\nDistancia Entre Plantas: 10 cm\nLuz Solar: Sol directo o media sombra\nRiego: Constante y frecuente\nTiempo Cosecha: 3 a 5 semanas (20 a 35 días)',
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
          'Rabano',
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
