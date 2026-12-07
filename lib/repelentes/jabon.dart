import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class JabonScreen extends StatefulWidget {
  const JabonScreen({super.key});

  @override
  State<JabonScreen> createState() => _JabonScreen();
}

class _JabonScreen extends State<JabonScreen > {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
    HuertoInfo(
      titulo: 'Jabón Potásico o Jabón Neutro',
      descripcion:'Elimina la capa cerosa protectora de insectos chupadores como pulgones y cochinillas sin dañar a la planta',
      imagen: '',
    ),
    HuertoInfo(
      titulo: 'Ingredientes',
      descripcion:'15 a 30 gramos de jabón potásico (o jabón blanco de pasta rallado) por cada litro de agua tibia',
      imagen: '',
    ),
    HuertoInfo(
      titulo: 'Preparación',
      descripcion:' Disuelve bien el jabón en el agua y pulveriza directamente sobre las zonas donde estén los insectos',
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
          'Jabón Potásico',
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
