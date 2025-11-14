import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter UI Challenge',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter UI Challenge'),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Welcome message
            const Text(
              'Welcome to Flutter! 🎉',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Displaying an image from the internet
            Image.network(
              'https://flutter.dev/assets/homepage/carousel/slide_1-bg-opt-c583dd4870b732870597e37f16696bbf08154ecd5603a118ec47a6caefcdf564.jpg',
              width: 250,
            ),

            const SizedBox(height: 20),

            // Interactive button
            ElevatedButton(
              onPressed: () {
                print('Button clicked! 🎯');
              },
              child: const Text('Click Me'),
            ),
          ],
        ),
      ),
    );
  }
}
