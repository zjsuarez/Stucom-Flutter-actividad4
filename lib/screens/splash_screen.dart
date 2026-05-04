import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Justin Suárez')),
      body: Center(
        child: Column(
          children: [
            Image(
              image: Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSfvcYNRJ7h6rDiAkb-v8Oa5gUUTVGrZ7sQFg&s',
              ).image,
              height: 200,
            ),
            Text("Viva la vida"),
            const SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
    ;
  }
}
