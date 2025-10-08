import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'home/home_page.dart';
import 'stats/stats_page.dart';
import 'daily/daily_page.dart';
import 'grow/grow_page.dart'; 

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final Color selectedColor = const Color(0xFF673AB7); 

  final _screens = const [
    HomePage(),
    StatsPage(),
    GrowPage(),
    DailyPage(),
  ];

  final _items = [
    SalomonBottomBarItem(
        icon: const Icon(Icons.home_rounded),
        title: const Text("Home"),
        selectedColor: const Color(0xFF673AB7)),
    SalomonBottomBarItem(
        icon: const Icon(Icons.bar_chart_rounded),
        title: const Text("Stats"),
        selectedColor: const Color(0xFF673AB7)),
    SalomonBottomBarItem(
        icon: const Icon(Icons.trending_up_rounded),
        title: const Text("Grow"),
        selectedColor: const Color(0xFF673AB7)),
    SalomonBottomBarItem(
        icon: const Icon(Icons.calendar_today_rounded),
        title: const Text("Daily"),
        selectedColor: const Color(0xFF673AB7)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posture Track'),
        centerTitle: false,
      ), 
      
      body: _screens[_currentIndex],
      
      // La barra de navegación flotante y redondeada
      bottomNavigationBar: Card(
        elevation: 6,
        margin: const EdgeInsets.all(16.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
        child: SalomonBottomBar(
          duration: const Duration(milliseconds: 400),
          items: _items,
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          itemPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
        ),
      ),
    );
  }
}