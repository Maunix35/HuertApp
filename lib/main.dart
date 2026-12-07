//import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:huert_app/cuidado_huerto.dart';
import 'package:huert_app/conocetuhuerto.dart';
import 'package:huert_app/crear_huerto.dart';
import 'package:huert_app/styles/app_colors.dart';
//import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/widgets/app_button.dart';
import 'package:huert_app/cultivos_guia.dart';
import 'package:huert_app/intro_screen.dart';
import 'package:huert_app/widgets/custom_app_bar.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFEFF1F8),
      ),
      home: const IntroScreen(),
    );
  }
}

class HuertappHomePage extends StatelessWidget {
  const HuertappHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        titleImage: 'assets/images/title.png',
        title: 'HUERTApp',
        showBack: false,
      ),
      body: Center(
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
                    emoji: '🌱',
                    text: 'CONOCE TU HUERTO',
                    color: greenapp,
                    onPressed: () {
                      Navigator.push(
                         context,
                         MaterialPageRoute(builder: (context) => const Conocetuhuerta()),
                      );
                   },
                  ),
                  AppButton(
                     emoji:'🪏',
                     text: 'CREA TU HUERTO',
                     color: greenapp,
                     onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CreaHuerto()),
                        );
                     },
                  ),
                  AppButton(
                     emoji:'👨🏼‍🌾',
                     text: 'GUÍA DE CULTIVOS',
                     color: greenapp,
                     onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const GuiaCultivos()),
                        );
                     },
                  ),
                  AppButton(
                     emoji:'🤲',
                     text: 'CUIDADOS',
                     color: greenapp,
                     onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CuidadoHuerta()),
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