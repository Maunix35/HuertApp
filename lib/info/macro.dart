import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
import 'package:huert_app/styles/tts_service.dart';

class MacroScreen extends StatefulWidget {
  const MacroScreen({super.key});

  @override
  State<MacroScreen> createState() => _MacroScreen();
}

class _MacroScreen extends State<MacroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: '¿Por qué un macrotúnel?',
       descripcion:'El macrotúnel ayuda a mantener los cultivos protegidos contra plagas y enfermedades, así como a obtener una mejor calidad en los mismos.',
       imagen: '',
   ),
   HuertoInfo(
       titulo: '',
       descripcion:'La siguiente guía se considera material para un macrotúnel de 30 m de largo por 3 m de ancho.',
       imagen: '',
   ),
   HuertoInfo(
       titulo: 'Materiales',
       descripcion:'10 varillas de 3/8".\n9 m de tubo galvanizado de 1/2".\n3 m de solera de 1/2" × 3/16".\n20 kg de alambre galvanizado calibre 14.\n2 kg de soldadura E6013 de 3/32".6 bisagras tubulares de 1/2".\nPintura anticorrosiva.\n68 m de malla antiáfidos 40 × 25, de 3.65 m de ancho..',
       imagen: '',
   ), 
   HuertoInfo(
       titulo: 'Preparación',
       descripcion:'Cortar las varillas en tramos de 6 m.\nCortar los tubos en secciones de 30 cm y conformar uno de sus extremos en punta tipo estaca.',
       imagen: '',
   ),
  HuertoInfo(
       titulo: '',
       descripcion:'La solera se cortará en tramos de 5 cm y, en el centro de cada pieza, se realizará una perforación con una broca de 1/2".',
       imagen: '',
   ),
   HuertoInfo(
       titulo: '',
       descripcion:'ada uno de los tubos irá soldado al centro de la solera perforada. Posteriormente, se introducirán 10 cm de la varilla dentro del tubo y se soldará al conjunto para formar la estaca.',
       imagen: '',
   ),
HuertoInfo(
       titulo: '',
       descripcion:'Cada uno de los tubos irá soldado al centro de la solera perforada. Posteriormente, se introducirán 10 cm de la varilla en cada estaca y se realizarán las soldaduras correspondientes. De esta forma, cada varilla contará con dos estacas, una en cada extremo.',
       imagen: '',
   ),
   HuertoInfo(
       titulo: '',
       descripcion:'Las varillas formarán los arcos de la estructura. Para ello, las estacas se enterrarán a lo ancho del terreno, con una separación de 3 m entre ambos extremos de cada arco y una distancia de 2 m entre cada arco consecutivo.',
       imagen: '',
   ),
   HuertoInfo(
       titulo: '',
       descripcion:'Una vez colocados los arcos, estos se sujetarán con alambre galvanizado de forma cruzada. El alambre se fijará desde la base de un arco al siguiente, a una altura de 1.20 m.',
       imagen: '',
   ),
   HuertoInfo(
       titulo: '',
       descripcion:'Finalmente, se instalará una línea adicional de alambre galvanizado en la base de la estructura. Esta línea se amarrará a cada uno de los arcos a lo largo del macrotúnel,',
       imagen: '',
   ),
   HuertoInfo(
       titulo: 'Cubierta',
       descripcion:'Se cortarán dos tramos de malla de 30 m de longitud cada uno. Ambos paños se coserán a lo largo de sus bordes para formar una sola cubierta que se instalará sobre la estructura',
       imagen: '',
   ),
    HuertoInfo(
       titulo: '',
       descripcion:'Una vez colocada la malla sobre la estructura, se deberá tensar lo más posible y fijar mediante costura a los arcos ubicados en ambos extremos.',
       imagen: '',
   ),
    HuertoInfo(
       titulo: '',
       descripcion:'En uno de los extremos del macrotúnel se instalará una tapa elaborada con malla. Esta se ajustará a la forma de la estructura y se fijará mediante costura.',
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
          'Macrotunel',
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