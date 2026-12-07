import 'package:flutter/material.dart';
import 'package:huert_app/info/que_es_un_huerto.dart';
import 'package:huert_app/info/considera.dart';
import 'package:huert_app/info/tipos_de_huertos.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/widgets/app_button.dart';
import 'package:huert_app/info/info_tool.dart';
class Conocetuhuerta extends StatelessWidget {
  const Conocetuhuerta({super.key});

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
          'Conoce tu huerto',
          style: AppTextStyles.appBarTitle,
        ),
      ), 
      body:Center(    
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,                                   
            physics: const NeverScrollableScrollPhysics(), 
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1,
            children: [
                     AppButton(
                          emoji: '❓',
                          text: '¿QUÉ ES UN HUERTO?',
                          color: greenapp,
                          onPressed: () {
                               Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const QueEsHuertoScreen()),
                               );
                         }
                      ),
                     AppButton(
                                      emoji: '🌱',  
                                      text: 'TIPOS DE HUERTOS',
                                      color: greenapp,
                                      onPressed: () {
                                          Navigator.push(
                                              context,
                                               MaterialPageRoute(builder: (context) => const TiposhuertosScreen()),
                                          );
                                      },
                                  ),
                     AppButton(
                                      emoji: '📋',
                                      text: 'TOMA EN CUENTA',
                                      color: greenapp,
                                      onPressed: () {
                                         Navigator.push(
                                            context,
                                            MaterialPageRoute(builder: (context) => const ConsideraScreen()),
                                         );
                                      },
                                  ),
                     AppButton(
                        emoji: '⚒️',
                        text: 'HERRAMIENTAS',
                        color: greenapp,
                        onPressed: () {
                            Navigator.push(
                               context,
                               MaterialPageRoute(builder: (context) => const ToolScreen()),
                            );
                        },
                      ),
            ],
          ),    
        ),
      ),
    );
  }
}
