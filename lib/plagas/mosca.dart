import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class MoscaScreen extends StatefulWidget {
  const MoscaScreen({super.key});

  @override
  State<MoscaScreen> createState() => _MoscaScreen();
}

class _MoscaScreen extends State<MoscaScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
    titulo: 'Cómo identificarla:',
    descripcion:'Pequeñas mosquitas de color blanco (aprox. 2 mm) que vuelan al mover las hojas. Se alojan en el envés succionando la savia y debilitando la planta',
    imagen: '',
       
   ),
   HuertoInfo(
    titulo: 'Plantas más afectadas',
    descripcion:'Tomate, chile, calabacín y berenjena',
    imagen: '',
  ),
  HuertoInfo(
    titulo: 'Solución ecológica',
    descripcion:'Coloca trampas o placas cromáticas amarillas con pegamento alrededor de las macetas (el color amarillo las atrae)',
    imagen: '',
  ),
  HuertoInfo(
    titulo: '',
    descripcion:' Aplica preparado de jabón potásico o macerado de ajo con ajenjo',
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
          'Mosca blanca',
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
