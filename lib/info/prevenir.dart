import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class PrevenirScreen extends StatefulWidget {
  const PrevenirScreen({super.key});
  @override
  State<PrevenirScreen> createState() => _PrevenirScreen();
}

class _PrevenirScreen extends State<PrevenirScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
 
final List<HuertoInfo> _textos = [
  HuertoInfo(
    titulo: 'Prevenir antes que curar',
    descripcion:'En agricultura ecológica, la mejor defensa es mantener plantas fuertes mediante un riego adecuado, fertilización constante con composta y buena ventilación',
    imagen: '',
  ),
  HuertoInfo(
    titulo: 'Plantas protectoras y aromáticas',
    descripcion:'Siembra caléndula, albahaca, romero o tomillo cerca de tus hortalizas. Sus aromas repelen moscas, hormigas y pulgones, además de atraer abejas y polinizadores',
    imagen: '',
  ),
  HuertoInfo(
    titulo: ' Cuidado con el exceso de abono',
    descripcion:'Un exceso de nitrógeno o fertilizante hace que las hojas crezcan muy blandas y jugosas, lo que atrae rápidamente a colonias de pulgones. Usa abono orgánico de forma equilibrada.',
    imagen: '',
  ),
  HuertoInfo(
    titulo: 'Trampas cromáticas y barreras físicas',
    descripcion:'Coloca placas de color amarillo o azul con pegamento cerca de tus macetas; el color atrae a las moscas blancas y trips. Usa cáscaras de huevo alrededor del tallo contra babosas.',
    imagen: '',
  ),
  HuertoInfo(
    titulo: 'Conoce a los amigos del huerto',
    descripcion:'No todos los insectos son dañinos. Las mariquitas, las crisopas, las arañas y las avispas pequeñas son depredadores naturales que devoran a los pulgones y cuidan tu cultivo',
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
        title: const Text('Prevenir', style: AppTextStyles.appBarTitle,),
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