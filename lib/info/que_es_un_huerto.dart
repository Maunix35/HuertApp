import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
//import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';
import 'package:huert_app/widgets/custom_app_bar.dart';

class QueEsHuertoScreen extends StatefulWidget {
  const QueEsHuertoScreen({super.key});

  @override
  State<QueEsHuertoScreen> createState() => _QueEsHuertoScreenState();
}

class _QueEsHuertoScreenState extends State<QueEsHuertoScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
    HuertoInfo(
      titulo:'',
      descripcion:'Un huerto es un area de tierra o un espacio con macetas en casa donde podemos sembrar y ver crecer nuestras propias plantas.',
      imagen: 'assets/images/huerto1.png',
    ),
     HuertoInfo(
      titulo:'',
      descripcion:'Es un rincón especial para cultivar verduras frescas, ricas hierbas o plantas medicinales para la salud y hasta algunos árboles frutales',
      imagen: 'assets/images/huerto2.png',
    ),
     HuertoInfo(
      titulo:'',
      descripcion:'El principal motivo de tenerlo es cosechar con nuestras propias manos alimentos sanos y nutritivos para compartirlos y disfrutarlos en familia.',
     imagen: 'assets/images/huerto3.png',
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
     appBar: const CustomAppBar(title: '¿Qué es un huerto?'),
     body: Column(
        children: [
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