import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';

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
      descripcion:
          'Un huerto es un area de tierra o un espacio con macetas en casa donde podemos sembrar y ver crecer nuestras propias plantas.',
      imagen: 'assets/images/huerto1.png',
    ),
     HuertoInfo(
      titulo:'',
      descripcion:
          'Es un rincón especial para cultivar verduras frescas, ricas hierbas o plantas medicinales para la salud y hasta algunos árboles frutales',
      imagen: 'assets/images/huerto2.png',
    ),
     HuertoInfo(
      titulo:'',
      descripcion:
          'El principal motivo de tenerlo es cosechar con nuestras propias manos alimentos sanos y nutritivos para compartirlos y disfrutarlos en familia.',
     imagen: 'assets/images/huerto3.png',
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
          '¿Qué es un huerto?',
          style: AppTextStyles.appBarTitle,
        ),
      ),
      body: Column(
        children: [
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
        ],
      ),
    );
  }
}