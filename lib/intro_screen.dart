import 'dart:async';
import 'package:flutter/material.dart';
import 'main.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  //Tiempos de tracision  
  static const _logoTime = Duration(milliseconds: 2500);
  static const _totalTime = Duration(milliseconds: 7500);
  static const _fade = Duration(milliseconds: 800);

  int _step = 0;
  bool _navigated = false;
  final List<Timer> _timers = [];

  @override
  void initState() {
    super.initState();
    _timers.add(Timer(_logoTime, () {
      if (mounted) setState(() => _step = 1);
    }));
    _timers.add(Timer(_totalTime, _goToHome));
  }

  @override
  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    super.dispose();
  }

  void _goToHome() {
    if (!mounted || _navigated) return;
    _navigated = true;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: _fade,
        pageBuilder: (_, __, ___) =>  HuertappHomePage(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),


    );
  }

  void _onTap() {
    if (_step == 0) {
      setState(() => _step = 1);
    } else {
      _goToHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _onTap,
        child: AnimatedSwitcher(
          duration: _fade,
          child: _step == 0
              ? const _LogoPage(key: ValueKey('logo'))
              : const _InstitutionPage(key: ValueKey('institucion')),
        ),
      ),
    );
  }
}

/// Pantalla 1: logo de la aplicación
class _LogoPage extends StatelessWidget {
  const _LogoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        'assets/images/logo_huertapp.png',
        width: 400,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.eco, size: 120, color: Colors.green),
      ),
    );
  }
}


class _InstitutionPage extends StatelessWidget {
  const _InstitutionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset(
                  'assets/images/Logo-TecNM.png',
                  height: 90,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.school, size: 70),
                ),
                Image.asset(
                  'assets/images/header_ITSX.png',
                  height: 90,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.account_balance, size: 70),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
