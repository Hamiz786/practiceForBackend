import 'package:flutter/material.dart';
import 'package:practiceforbackend/signin.dart';

class ddashboard extends StatefulWidget {
  const ddashboard({super.key});

  @override
  State<ddashboard> createState() => _ddashboardState();
}

class _ddashboardState extends State<ddashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => signin()),
            );
          },
          child: Text("Backend Get Started"),
        ),
      ),
    );
  }
}
