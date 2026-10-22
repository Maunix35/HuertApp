import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';

class ConsideraScreen extends StatefulWidget {
  const ConsideraScreen({super.key});
  @override
  State<ConsideraScreen> createState() => _ConsideraScreen();
}

class _ConsideraScreen extends State<ConsideraScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
 
final List<HuertoInfo> _textos = [
  HuertoInfo(
    titulo: 'Luz solar',
    descripcion:'Dirección, incidencia, áreas con luz y sombras.Es recomendable 6-8 horas diarias de luz solar.',
    imagen: 'assets/images/horario.png',
  ),
  HuertoInfo(
    titulo: 'Agua',
    descripcion:'Es recomendable contar con una toma de agua cercana.',
    imagen: 'assets/images/riego.png',
  ),
  HuertoInfo(
    titulo: 'Plantas',
    descripcion: 'Es recomendable asociar diferentes tipos de plantas para diversificar.',
    imagen: 'assets/images/seleccion_hortalizas.png',
  ),
  HuertoInfo(
    titulo: 'Grupos funcionales',
    descripcion:'Existen organismos benéficos y perjudiciales para nuestras plantas, es importante saber indentificarlos.',
    imagen: 'assets/images/organismos.png',
  ),
  HuertoInfo(
    titulo: 'Suelo',
    descripcion:'Las plantas necesitan un suelo fértil de color café a negro con suficiente materia orgánica para poder desarrollarse.',
    imagen: 'assets/images/suelo_fertil.png',
  ),
  HuertoInfo(
    titulo: 'Personas',
    descripcion:'Es importante la disciplina, el orden y la dedicación para cuidar de forma responsable el huerto.',
    imagen: 'assets/images/persona_cuidando.png',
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
        title: const Text('TOMA EN CUENTA', style: AppTextStyles.appBarTitle,),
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