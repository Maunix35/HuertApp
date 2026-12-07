import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class RiegoScreen extends StatefulWidget {
  const RiegoScreen({super.key});
  @override
  State<RiegoScreen> createState() => _RiegoScreen();
}
class _RiegoScreen extends State<RiegoScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: '¿Cuándo y cómo regar?',
       descripcion:'Riega muy temprano por la mañana (de 6 a 8 AM) o por la tarde (de 5 a 7 PM). Aplica el agua directo a la tierra y no en las hojas para evitar hongos.',
       imagen: '',
   ), 
   HuertoInfo(
       titulo: 'Rigo con manguera',
       descripcion:'La opción menos recomendable por el desperdicio de agua. Además, si no controlas la presión, puedes dañar las plantas. Procura utilizar siempre una boquilla reguladora.',
       imagen: '',
   ), 
   HuertoInfo(
       titulo: 'Riego suave para plantas jóvenes',
       descripcion:'Ideal para semilleros y plantas pequeñas. Vierte el agua despacio sobre la tierra. Usa una regadera con orificios finos para no desenterrar las semillas ni doblar los tallos delicados.',
       imagen: '',
   ), 
   HuertoInfo(
       titulo: 'Riego por Goteo ',
       descripcion:'El mejor método para ahorrar agua. Coloca mangueras con pequeños orificios sobre la tierra. El agua caerá directamente a la raíz sin desperdiciarse.',
       imagen: '',
   ),
   HuertoInfo(
       titulo: 'Protege la humedad ',
       descripcion:'Coloca una capa delgada de paja u hojas secas sobre la tierra. Esto evita que el sol evapore el agua, guardando la humedad por más tiempo para que riegues menos',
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
          'Riego',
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
