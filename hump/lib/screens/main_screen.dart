import 'package:flutter/material.dart';
import 'package:hump/screens/user-settings/settings_page.dart';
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

  final _screens = const [
    HomePage(),
    StatsPage(),
    GrowPage(),
    DailyPage(),
    SettingsPage(),
  ];

  final _items = [
    SalomonBottomBarItem(
        icon: const Icon(Icons.home_rounded),
        title: const Text("Exercises"),
        selectedColor: const Color.fromARGB(255, 0, 0, 0)),
    SalomonBottomBarItem(
        icon: const Icon(Icons.bar_chart_rounded),
        title: const Text("Progress"),
        selectedColor: const Color.fromARGB(255, 0, 0, 0)),
    SalomonBottomBarItem(
        icon: const Icon(Icons.rocket_launch_rounded ),
        title: const Text("Discover"),
        selectedColor: const Color.fromARGB(255, 0, 0, 0)),
    SalomonBottomBarItem(
        icon: const Icon(Icons.person_rounded),
        title: const Text("Profile"),
        selectedColor: const Color.fromARGB(255, 0, 0, 0)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hump Out'),
        centerTitle: false,
      ),

      body: _screens[_currentIndex],

      // La barra de navegación flotante y redondeada
      bottomNavigationBar: Card(
        elevation: 6,
        margin: const EdgeInsets.all(16.0),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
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
