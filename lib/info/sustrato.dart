import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class SustratoScreen extends StatefulWidget {
  const SustratoScreen({super.key});

  @override
  State<SustratoScreen> createState() => _SustratoScreen();
}

class _SustratoScreen extends State<SustratoScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: 'Materiales',
       descripcion:'Necesitas la mitad de tierra de jardín (50%), una cuarta parte de tepezil para que respire (25%) y una cuarta parte de composta para alimentarla (25%)."',
       imagen: 'assets/images/tools/palas.png',
  ),
   HuertoInfo(
       titulo: 'Composta',
       descripcion:'La composta se compone de restos de alimentos no cocidos, como cascarones de frutas y verduras, residuos de café y hojas de té."',
       imagen: 'assets/images/tools/palas.png',
  ),
  HuertoInfo(
       titulo: 'Colar la tierra',
       descripcion:'Pasa la tierra y la composta por una malla o colador amplio. Retira las piedras grandes, basura o ramas duras."',
       imagen: 'assets/images/tools/palas.png',
  ),
  HuertoInfo(
       titulo: 'Revolver la mezcla',
       descripcion:'Vierte la tierra, el tepezil y la composta en una cubeta o charola. Con ayuda de una palita de mano, revuelve todos los ingredientes."',
       imagen: 'assets/images/tools/palas.png',
  ),
  HuertoInfo(
       titulo: 'Humedecer la mezcla',
       descripcion:'Vierte la tierra, el tepezil y la composta en una cubeta o charola. Con ayuda de una palita de mano, revuelve todos los ingredientes."',
       imagen: 'assets/images/tools/palas.png',
  ),
 HuertoInfo(
       titulo: 'Esparce la mezcla',
       descripcion:'Esparce la mezcla a lo largo de la cama de cultivo o llena tus macetas evitando compactar la mezcla."',
       imagen: 'assets/images/tools/palas.png',
  ),
 HuertoInfo(
       titulo: 'Esparce la mezcla',
       descripcion:'Esparce la mezcla a lo largo de la cama de cultivo o llena tus macetas evitando compactar la mezcla."',
       imagen: 'assets/images/tools/palas.png',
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
          'Suelo y sustrato',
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