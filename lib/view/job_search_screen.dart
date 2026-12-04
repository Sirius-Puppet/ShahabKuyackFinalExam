import 'package:flutter/material.dart';

class JobSearchScreen extends StatelessWidget {
  const JobSearchScreen({super.key});
  @override
  Widget build(BuildContext context) {
    print('JobSearchScreen build method called');
    return const Scaffold(
      body: Center(
        child: Text('Job Search Screen'),
      ),
    );
  }
}