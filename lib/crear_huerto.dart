import 'package:flutter/material.dart';
import 'package:huert_app/info/huerto_blando.dart';
import 'package:huert_app/info/huerto_maceta.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/widgets/app_button.dart';
import 'package:huert_app/info/sustrato.dart';
import 'package:huert_app/info/macro.dart';

class CreaHuerto extends StatelessWidget {
  const CreaHuerto({super.key});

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
          'Crea tu huerto',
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
                emoji: '🌱',
                text: 'CAMA DE CULTIVO',
                color: greenapp,
                onPressed: () {
                   Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HuertoBlandoScreen()),
                   );
                },
              ),
              AppButton(
                 emoji: '🪴',
                 text: 'MACETAS',
                 color: greenapp,
                 onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HuertoMacetaScreen()),
                    );
                 },
              ),
              AppButton(
                 emoji: '​🍂',
                 text: 'SUSTRATO',
                 color: greenapp,
                 onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SustratoScreen()),
                    );
                  },
              ),
              AppButton(
              emoji: '🛖',
              text: 'MACROTÚNEL',
              color: greenapp,
              onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MacroScreen()),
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