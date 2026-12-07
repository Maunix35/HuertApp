import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class GusanoScreen extends StatefulWidget {
  const GusanoScreen({super.key});

  @override
  State<GusanoScreen> createState() => _GusanoScreen();
}

class _GusanoScreen extends State<GusanoScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
    HuertoInfo(
      titulo: 'Cómo identificarlo',
      descripcion:'Agujeros grandes en las hojas o frutos masticados, acompañados de pequeñas bolitas negras (excrementos) sobre las hojas',
      imagen: '',
  ),
  HuertoInfo(
     titulo: 'Plantas más afectadas',
     descripcion:'Col, brócoli, tomate y lechuga',
     imagen: '',
  ),
  HuertoInfo(
     titulo: 'Solución ecológica',
     descripcion:'Revisión y retiro manual,al ser grandes, se pueden retirar con la mano por las mañanas.',
     imagen: '',
  ),
  HuertoInfo(
     titulo: '',
     descripcion:'Aplicación de Bacillus thuringiensis (BT) (insecticida biológico seguro para humanos y animales)',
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
          'Oruga y gusanos',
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
