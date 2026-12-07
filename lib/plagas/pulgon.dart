import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class PulgonScreen extends StatefulWidget {
  const PulgonScreen({super.key});

  @override
  State<PulgonScreen> createState() => _AcaroScreen();
}

class _AcaroScreen extends State<PulgonScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: 'Cómo identificarlo',
       descripcion:' Insectos pequeños de 1.5 a 2 mm que viven en colonias en los brotes tiernos y envés de las hojas. Deforman las hojas y segregan una sustancia pegajosa (melaza) que atrae hormigas',
       imagen: '',
       
   ),
   HuertoInfo(
       titulo: 'Plantas más afectadas',
       descripcion:'Tomate, chile, acelga, col y lechuga',
       imagen: ' ',
   ), 
  HuertoInfo(
       titulo: 'Solución ecológica',
       descripcion:'Lava los brotes afectados con un chorro suave de agua o quítalos manualmente si son pocos',
       imagen: '',
   ),
  HuertoInfo(
       titulo: '',
       descripcion:'Pulveriza jabón potásico o infusión de ajo',
       imagen: '',
   ), 
  HuertoInfo(
       titulo: '',
       descripcion:'Siembra albahaca, caléndula o cilantro cerca para repelerlos o atraer mariquitas',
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
          'Pulgon',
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
