import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/widgets/app_button.dart';
import 'package:huert_app/cultivos/tomate.dart';
import 'package:huert_app/cultivos/chile.dart';
import 'package:huert_app/cultivos/rabano.dart';
import 'package:huert_app/cultivos/cilantro.dart';
import 'package:huert_app/cultivos/cebolla.dart';
import 'package:huert_app/cultivos/ajo.dart';

class GuiaCultivos extends StatelessWidget {
  const GuiaCultivos({super.key});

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
          'Guía de cultivos',
          style: AppTextStyles.appBarTitle,
        ),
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
              emoji: '🍅',
              text: 'TOMATE',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                      MaterialPageRoute(builder: (context) => const TomateScreen()),
                );
              },
            ),
            AppButton(
              emoji: '🌶️',
              text: 'CHILE JALAPEÑO',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                      MaterialPageRoute(builder: (context) => const ChileScreen()),
                );
              },
            ),
            AppButton(
              emoji: '🫜',
              text: 'RABANO',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                      MaterialPageRoute(builder: (context) => const RabanoScreen()),
                );
              },
            ),
            AppButton(
              emoji: '☘️​',
              text: 'CILANTRO',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                      MaterialPageRoute(builder: (context) => const CilantroScreen()),
                );
              },
            ),
            AppButton(
              emoji: '🧅',
              text: 'CEBOLLA',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                      MaterialPageRoute(builder: (context) => const CebollaScreen()),
                );
              },
            ),
            AppButton(
              emoji: '🧄​',
              text: 'Ajo',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                      MaterialPageRoute(builder: (context) => const Ajoscreen()),
                );
              },
            ),
          ],
        ),
        ),
      )
    );
  }
}