import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';
class HuertoBlandoScreen extends StatefulWidget {
  const HuertoBlandoScreen({super.key});

  @override
  State<HuertoBlandoScreen> createState() => _HuertoblandoState();
}

class _HuertoblandoState extends State<HuertoBlandoScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
 
final List<HuertoInfo> _textos = [
   HuertoInfo(
    titulo: 'Medir y marcar el terreno',
    descripcion:
        'Con la ayuda de unas estacas de madera y un cordón, marca en el suelo un rectángulo de 1 metro de ancho por 3 metros de largo.',
    imagen: 'assets/images/huerto_blando/delimitar_huerto.gif',
  ),
  HuertoInfo(
    titulo: 'Limpiar la zona',
    descripcion:
        'Quita todo el pasto, las piedras y las hierbas silvestres que estén dentro del espacio que acabas de marcar.',
    imagen: 'assets/images/huerto_blando/limpieza_huerto.gif',
  ),
  HuertoInfo(
    titulo: 'Aflojar la tierra dura',
    descripcion:
        'Clava una pala o un pico para ablandar la tierra. Si el suelo es muy duro, riégalo muy bien durante dos días seguidos antes de empezar a trabajar para que se suavice.',
    imagen: 'assets/images/huerto_blando/ablandar_tierra.gif',
  ),
  HuertoInfo(
    titulo: 'Alisar y proteger el borde',
    descripcion:
        'Para que la tierra no se desparrame, rodea los bordes del rectángulo con tablas de madera o troncos de bambú.',
    imagen: 'assets/images/huerto_blando/bordes_bambu.gif',
  ),
  HuertoInfo(
    titulo: 'Alimentar la tierra',
    descripcion:
        'Riega generosamente la cama de cultivo. Después, pon encima una capa gruesa de abono orgánico para darle nutrientes a las plantas.',
    imagen: 'assets/images/huerto_blando/riego_abono_huerto.gif',
  ),
  HuertoInfo(
    titulo: 'Acolchado',
    descripcion:
        'Cubre todo con paja u hojarasca seca. Esto ayuda a mantener la humedad de la tierra.',
    imagen: 'assets/images/huerto_blando/acolchado.gif',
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
          'Cama de cultivo',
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