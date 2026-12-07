import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class TiposhuertosScreen extends StatefulWidget {
  const TiposhuertosScreen({super.key});

  @override
  State<TiposhuertosScreen> createState() => _TiposhuertosScreenState();
}
class _TiposhuertosScreenState extends State<TiposhuertosScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
    titulo: 'Huerto blando',
    descripcion:
        'Es el huerto tradicional, donde las plantas se cultivan directamente en la tierra de un patio o jardín.',
    imagen:'assets/images/huerto_blando.png',
  ),
  HuertoInfo(
    titulo: 'Huerto duro',
    descripcion:
        'Las plantas se cultivan en macetas, recipientes o cajones. Es útil cuando no tenemos tierra disponible, por ejemplo, en balcones, azoteas o patios con piso. ',
    imagen:'assets/images/huerto_duro.png',
  ),
  HuertoInfo(
    titulo: 'Huerto vertical',
    descripcion:
        'Es un huerto que aprovecha las paredes o muros para colocar plantas. Se pueden utilizar estructuras con macetas y colocarlos de forma vertical.',
    imagen:'assets/images/huerto_vertical.png',
  ),
  HuertoInfo(
    titulo: 'Huerto colgante',
    descripcion:
        'Las plantas en recipientes que se pueden colgar. Es útil cuando no tenemos espacio disponible en el suelo o paredes.',
    imagen:'assets/images/huerto_colgante.png',
    ),
  HuertoInfo(
    titulo: 'Huerto invernadero',
    descripcion:
        'Es un espacio cerrado y protegido generalmente con plástico. Permite cultivar plantas manteniendo un mayor control de temperatura, humedad y luz.',
    imagen:'assets/images/huerto_invernadero.png',
  ),
  HuertoInfo(
    titulo: 'Huerto hidropónico',
    descripcion:
        'Se utiliza principalmente agua en lugar de tierra. Se puede cultivar plantas aromáticas y medicinales, y también algunas hortalizas.',
    imagen: 'assets/images/huerto_hidroponico.png',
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
          'Tipos de huertos',
          style: AppTextStyles.appBarTitle,
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          SizedBox(
            height:600,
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
               }
            ),
          ),
          const SizedBox(height: 16),
          CarouselDots(
               itemCount: _textos.length,
               currentPage: _currentPage,
               activeColor: greenapp,
          ),
        ],
      ),
    );
  }
}