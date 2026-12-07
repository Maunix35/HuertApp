import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/widgets/app_button.dart';
import 'package:huert_app/repelentes/rep_ajo.dart';
import 'package:huert_app/repelentes/jabon.dart';
import  'package:huert_app/repelentes/cola_cab.dart';


class RepelenteScreen extends StatelessWidget {
  const RepelenteScreen({super.key});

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
          'Repelentes',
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
              emoji: '🧄 & 🧅',
              text: 'REPELENTE DE AJO Y CEBOLLA',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                   MaterialPageRoute(builder: (context) => const RepAjoScreen()),
                );
              },
            ),
            AppButton(
              emoji: '🧼',
              text: 'JABÓN POTÁSICO',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                   MaterialPageRoute(builder: (context) => const JabonScreen()),
                );
              },
            ),
            AppButton(
              emoji: '🌿',
              text: 'COLA DE CABALLO',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                   MaterialPageRoute(builder: (context) => const ColaCabScreen()),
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