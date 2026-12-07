import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_colors.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/widgets/app_button.dart';
import 'package:huert_app/info/prevenir.dart';
import 'package:huert_app/plagas.dart';
import 'package:huert_app/repelentes.dart';

class SaludScreen extends StatelessWidget {
  const SaludScreen({super.key});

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
          'Salud del huerto',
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
                  emoji: '⚠️​',
                  text: 'PREVENCIÓN',
                  color: greenapp,
                  onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const PrevenirScreen()),
                      );
                  }
               ),
               AppButton(
                  emoji: '🪳​',
                  text: 'CONTROL DE PLAGAS',
                  color: greenapp,
                  onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const PlagaScreen()),
                      );
                  }
               ),
               AppButton(
                  emoji: '🚫​',
                  text: 'REPELENTES ECOLOGICOS',
                  color: greenapp,
                  onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RepelenteScreen()),
                      );
                  }
               ),
            ],
          ),    
        ),
      ),
    );
  }
}
