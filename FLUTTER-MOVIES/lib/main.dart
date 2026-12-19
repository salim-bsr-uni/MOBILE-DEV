import 'package:flutter/material.dart';
import 'screens/ex1_page.dart';
import 'screens/ex2_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    Exercice1Page(),
    Exercice2Page(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.smart_display),
              label: 'Exercice 1',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view),
              label: 'Exercice 2',
            ),
          ],
        ),
      ),
    );
  }
}
