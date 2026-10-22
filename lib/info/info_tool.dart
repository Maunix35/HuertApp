import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/huerto_info.dart';
import 'package:huert_app/widgets/info_card.dart';
import 'package:huert_app/widgets/carousel_dots.dart';

class ToolScreen extends StatefulWidget {
  const ToolScreen({super.key});

  @override
  State<ToolScreen> createState() => _ToolScreen();
}
class _ToolScreen extends State<ToolScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
 
final List<HuertoInfo> _textos = [
   HuertoInfo(
       titulo: 'Palas',
       descripcion:'De diferentes formas y tamaños son útiles para cavar hoyos, transplantar, mover o cargar materiales. ',
       imagen: 'assets/images/tools/palas.png',
  ),
  HuertoInfo(
      titulo: 'Azadón',
      descripcion:'Empleado para labrar, romper capas duras de la tierra, trazar surcos y eliminar hierbas.',
      imagen: 'assets/images/tools/azadon.png',
  ),
  HuertoInfo(
      titulo: 'Pico',
      descripcion:'Utilizado para golpear y aflojar terrenos severamente duros o compactados',
      imagen: 'assets/images/tools/pico.png',
  ),
  HuertoInfo(
      titulo: 'Regadera y manguera',
      descripcion:'Necesarios para suministrar agua de manera suave y controlada',
      imagen: 'assets/images/tools/regadera.png',
  ),
  HuertoInfo(
    titulo: 'Tijeras de podar:',
    descripcion:'Para eliminar ramas secas o realizar cortes limpios en ramas verdes y brotes',
    imagen: 'assets/images/tools/tijeras.png',
  ),
  HuertoInfo(
    titulo: 'Rastrillo',
    descripcion:'Útiles para allanar el terreno, retirar piedras u hojarasca y marcar surcos de siembra.',
    imagen: 'assets/images/tools/rastrillo.png',
  ),
  HuertoInfo(
    titulo: 'Carretilla',
    descripcion:'Facilitan el transporte cómodo de tierra, composta, abono o vegetación cortada dentro del huerto.',
    imagen: 'assets/images/tools/carretilla.png',
  ),
  HuertoInfo(
    titulo: 'Pulverizador',
    descripcion:'Utilizados para fumigar biopreparados caseros y aplicar fertilizantes.',
    imagen: 'assets/images/tools/pulv.png',
  ),
  HuertoInfo(
    titulo: 'Cortacésped y cortabordes eléctricos',
    descripcion:'Sirven para recortar plantas y pasto de forma fácil, rápida y sin riesgo de cortaduras.',
    imagen: 'assets/images/tools/poda.png',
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
          'HERRAMIENTAS',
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