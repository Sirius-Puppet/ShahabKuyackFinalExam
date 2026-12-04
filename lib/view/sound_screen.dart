import 'package:flutter/material.dart';

class SoundScreen extends StatelessWidget {
  const SoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print('SoundScreen build method called');
    return const Scaffold(
      body: Center(
        child: Text('Sound Screen'),
      ),
    );
  }
}