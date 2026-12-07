import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';
import 'package:huert_app/widgets/custom_app_bar.dart';
class TomateScreen extends StatefulWidget {
  const TomateScreen({super.key});

  @override
  State<TomateScreen> createState() => _TomateScreen();
}

class _TomateScreen extends State<TomateScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: 'Información',
       descripcion:'*Dificultad:* Media\n*Tipo Siembra:* Semillero y Directo\n*Profundidad Siembra:* 0.5 a 1 cm\n*DistanciaEntrePlantas:* 50 cm\n*Luz Solar:* Pleno sol (mínimo 6 horas)\n*Riego:* Frecuente y regular a la base\n*Tiempo de Cosecha:* 10 a 14 semanas (70 a 100 días)',
       imagen: '',
   ), 
   HuertoInfo(
       titulo: 'Siembra',
       descripcion:'Siembra las semillas en una charola de germinación a medio centímetro de profundidad.',
       imagen: '',
   ), 
   HuertoInfo(
       titulo: '',
       descripcion:'Manten el semillero húmedo y a la sombra tibia hasta que broten los primeros tallos',
       imagen: '',
   ), 
   HuertoInfo(
       titulo: 'Transplante',
       descripcion:'Cuando la plantita mida unos 12 centímetros o tenga 4 hojas fuertes, trasplántala a su maceta definitiva.',
       imagen: '',
   ),
   HuertoInfo(
       titulo: 'Tutor',
       descripcion:'Coloca una vara de madera o bambú (tutor) al lado del tallo para amarrarla suavemente conforme vaya creciendo.',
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
      appBar: const CustomAppBar(title: 'Tomate'),
      body: Column(
        children:[
          const SizedBox(height: 16),
          Expanded(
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