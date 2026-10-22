import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';

class HuertoMacetaScreen extends StatefulWidget {
  const HuertoMacetaScreen({super.key});

  @override
  State<HuertoMacetaScreen> createState() => _HuertoMacetaState();
}

class _HuertoMacetaState extends State<HuertoMacetaScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
 
final List<HuertoInfo> _textos = [
   HuertoInfo(
    titulo: 'Conseguir una maceta profunda',
    descripcion:
        'Busca un contenedor o maceta que tenga entre 40 y 50 centímetros de profundidad.',
    imagen: 'assets/images/maceta1.png',
  ),
  HuertoInfo(
    titulo: '',
    descripcion:
        'Asegúrate de que tenga agujeros abajo para que el agua salga bien y no se pudran las raíces.',
    imagen: 'assets/images/maceta2.png',
  ),
  HuertoInfo(
    titulo: 'Preparar la tierra',
    descripcion:
        'Para que las plantas crezcan felices en un espacio cerrado, prepara una mezcla ligera y nutritiva.',
    imagen: 'assets/images/maceta3.png',
  ),
  HuertoInfo(
    titulo: '',
    descripcion:
        'La mitad de tierra común (50%).\nUna cuarta parte de tepezil (25%).\n Una cuarta parte de composta (25%).',
    imagen: 'assets/images/maceta4.png',
  ),
  HuertoInfo(
    titulo: 'Buscar el sol',
    descripcion:
        'Coloca tus macetas en un lugar abierto donde reciban, como mínimo, medio día de sol directo.',
    imagen: 'assets/images/maceta5.png',
  ),
  HuertoInfo(
    titulo: 'Sembrar con suavidad',
    descripcion:
        'Para empezar, elige cultivos fáciles que adoren las macetas, como lechugas, rábanos o ajos.',
    imagen: 'assets/images/maceta6.png',
  ),
  HuertoInfo(
    titulo: 'Regar como una lluvia suave',
    descripcion:
        'En las macetas, el agua se evapora más rápido que en el suelo. Por eso, debes regar todos los días.',
    imagen: ' ',
  ),
  HuertoInfo(
    titulo: '',
    descripcion:
        'Usa una regadera y echa el agua poco a poco, de manera suave,',
    imagen: 'assets/images/maceta7.png',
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
          'Macetas',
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
               }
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