import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';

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
       descripcion:'Dificultad: Media\nTipo Siembra: Semillero y Directo\nProfundidad Siembra: 0.5 a 1 cm\nDistanciaEntrePlantas: 50 cm\nLuz Solar: Pleno sol (mínimo 6 horas)\nRiego: Frecuente y regular a la base\n Tiempo de Cosecha: 10 a 14 semanas (70 a 100 días)',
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
          'Tomate / Jitomate',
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