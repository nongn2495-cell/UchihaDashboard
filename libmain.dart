import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const UchihaApp());
}

class UchihaApp extends StatelessWidget {
  const UchihaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Uchiha Dashboard',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        colorScheme: ColorScheme.dark(primary: Colors.redAccent),
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UCHIHA PANEL ⚡'),
        centerTitle: true,
        backgroundColor: Colors.redAccent.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            buildTile(context, 'Aim Trainer', Icons.bolt, const AimTrainer()),
            buildTile(context, 'Dark Mode', Icons.dark_mode, null),
            buildTile(context, 'Sharingan', Icons.remove_red_eye, null),
            buildTile(context, 'Stats', Icons.bar_chart, null),
            buildTile(context, 'Settings', Icons.settings, null),
            buildTile(context, 'About', Icons.info, null),
          ],
        ),
      ),
    );
  }

  Widget buildTile(BuildContext context, String title, IconData icon, Widget? page) {
    return GestureDetector(
      onTap: () {
        if (page != null) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title đang phát triển...')),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.redAccent.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.redAccent, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.redAccent, size: 36),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class AimTrainer extends StatefulWidget {
  const AimTrainer({super.key});

  @override
  State<AimTrainer> createState() => _AimTrainerState();
}

class _AimTrainerState extends State<AimTrainer> {
  int score = 0;
  Offset targetPos = const Offset(150, 300);
  bool playing = false;
  final random = Random();

  void startGame() {
    setState(() {
      playing = true;
      score = 0;
      moveTarget();
    });
  }

  void moveTarget() {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    setState(() {
      targetPos = Offset(
        random.nextDouble() * (width - 100),
        random.nextDouble() * (height - 200) + 100,
      );
    });
  }

  void hitTarget() {
    if (!playing) return;
    setState(() {
      score++;
      moveTarget();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Aim Trainer'),
        backgroundColor: Colors.redAccent.shade700,
      ),
      body: Stack(
        children: [
          if (!playing)
            Center(
              child: ElevatedButton.icon(
                onPressed: startGame,
                icon: const Icon(Icons.play_arrow),
                label: const Text('BẮT ĐẦU'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          if (playing)
            Positioned(
              left: targetPos.dx,
              top: targetPos.dy,
              child: GestureDetector(
                onTap: hitTarget,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Colors.redAccent,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.adjust, color: Colors.white),
                ),
              ),
            ),
          Positioned(
            top: 16,
            left: 16,
            child: Text('Điểm: $score',
                style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}