import 'package:flutter/material.dart';
import 'launches_page.dart';
import 'rockets_page.dart';
import 'upcoming_launches_page.dart'; //
import 'splash_screen.dart'; // ✅ splash screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Launch App',
      theme: ThemeData.dark(),
      home: const SplashScreen(), //  من Splash
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Launch App'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LaunchesPage()),
                );
              },
              child: const Text("Past Launches"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UpcomingLaunchesPage()),
                );
              },
              child: const Text("Upcoming Launches"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RocketsPage()),
                );
              },
              child: const Text("Rockets"),
            ),
          ],
        ),
      ),
    );
  }
}
