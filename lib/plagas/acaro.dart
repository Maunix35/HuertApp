import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class AcaroScreen extends StatefulWidget {
  const AcaroScreen({super.key});

  @override
  State<AcaroScreen> createState() => _AcaroScreen();
}

class _AcaroScreen extends State<AcaroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
    titulo: 'Cómo identificarlo',
    descripcion:' Ácaros diminutos (0.1 a 0.5 mm) que aparecen en climas secos y calurosos',
    imagen: '',
  ),
  HuertoInfo(
    titulo: '',
    descripcion:'Provocan un punteado blanquecino o amarillento en las hojas, telarañas finas en el envés y rizado del follaje',
    imagen: '',
  ),
  HuertoInfo(
    titulo: 'Plantas más afectadas',
    descripcion:'Chile, tomate y frijol',
    imagen: '',
  ),
  HuertoInfo(
    titulo: 'Solución ecológica',
    descripcion:'Mantén buena humedad en el ambiente lavando el envés de las hojas con agua fría. Aplica infusión de ortiga o azufre en polvo si la plaga persiste',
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
          'Acaro',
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
