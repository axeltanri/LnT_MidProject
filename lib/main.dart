import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:midproject_bncc/models/fitness_data.dart';
import 'package:midproject_bncc/screens/home_page.dart';
import 'package:midproject_bncc/screens/steps_track_page.dart';
import 'package:midproject_bncc/screens/water_intake_page.dart';

void main() {
  runApp(const LondoBellFitnessApp());
}

class LondoBellFitnessApp extends StatelessWidget {
  const LondoBellFitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Londo Mau Sehat',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
      ),
      home: const MainNavigationScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  
  List<FitnessData> stepsList = [];
  List<FitnessData> waterList = [];

  double get todaySteps {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    try {
      return stepsList.firstWhere((e) => e.dateString == today).value;
    } catch (_) {
      return 0;
    }
  }

  double get todayWater {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    try {
      return waterList.firstWhere((e) => e.dateString == today).value;
    } catch (_) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomePage(steps: todaySteps, water: todayWater),
      StepsTrackPage(
        data: stepsList,
        onUpdate: () => setState(() {}),
      ),
      WaterIntakeScreen(
        data: waterList,
        onUpdate: () => setState(() {}),
      ),
    ];

    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.directions_walk), label: 'Steps'),
          NavigationDestination(icon: Icon(Icons.local_drink), label: 'Water'),
        ],
      ),
    );
  }
}