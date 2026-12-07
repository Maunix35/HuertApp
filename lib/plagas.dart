import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/widgets/app_button.dart';
import 'package:huert_app/plagas/pulgon.dart';
import 'package:huert_app/plagas/mosca.dart';
import 'package:huert_app/plagas/acaro.dart';
import 'package:huert_app/plagas/gusano.dart';
import 'package:huert_app/plagas/caracol.dart';

class PlagaScreen extends StatelessWidget {
  const PlagaScreen({super.key});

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
          'Plagas',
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
              emoji: '𖢥',
              text: 'PULGON',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                   MaterialPageRoute(builder: (context) => const PulgonScreen()),
                );
              },
            ),
            AppButton(
              emoji: '🪰',
              text: 'MOSCA BLANCA',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                   MaterialPageRoute(builder: (context) => const MoscaScreen()),
                );
              },
            ),
            AppButton(
              emoji: '𖢥',
              text: 'ACARO BLANCO',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                   MaterialPageRoute(builder: (context) => const AcaroScreen()),
                );
              },
            ),
            AppButton(
              emoji: '🐛',
              text: 'ORUGA Y GUSANOS',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                   MaterialPageRoute(builder: (context) => const GusanoScreen()),
                );
              },
            ),
            AppButton(
              emoji: '🐌',
              text: 'BABOSA Y CARACOLES',
              color: greenapp,
              onPressed: () {
                Navigator.push(
                   context,
                      MaterialPageRoute(builder: (context) => const CaracolScreen()),
                );
              },
            )
          ],
        ),
        ),
      )
    );
  }
}