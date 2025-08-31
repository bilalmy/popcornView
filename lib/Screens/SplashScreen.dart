import 'package:flutter/material.dart';
import 'package:popcorn_view/Screens/LoginStateCheck.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginStateCheck()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App title with gradient text
            Text(
            '🍿',
            style: TextStyle(fontSize: 60),
          ),
          const SizedBox(height: 5),

          // App title text with gradient
          Text(
            'Popcorn View',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              foreground: Paint()
                ..shader = LinearGradient(
                  colors: [Colors.orange, Colors.red, Colors.deepPurple],
                ).createShader(Rect.fromLTWH(0, 0, 200, 70)),
            ),
          ),
               SizedBox(height: 15),

              // Loading spinner
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.orangeAccent),
                strokeWidth: 5,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
