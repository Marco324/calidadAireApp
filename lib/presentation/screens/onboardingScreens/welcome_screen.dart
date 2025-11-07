import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; 

class WelcomeScreen extends StatelessWidget {
  static const name = 'welcome';
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 48),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('SAMUELON', style: textTheme.headlineLarge),
                Image(image: AssetImage('assets/logoApp.png')),
                Spacer(),
                Text(
                  'Monitorea y cuida tu respiración',
                  style: textTheme.bodyLarge,
                ),
                SizedBox(height: 24),
                FilledButton(
                  onPressed: () => context.go('/location-permission'),
                  child: Text('Iniciar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
