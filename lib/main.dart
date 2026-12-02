import 'package:flutter/material.dart';
import 'screen/home.dart';
import 'screen/setting.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override //1.put MyApp into State 
  State<MyApp> createState() => _MyAppState();
}
//2. create private State class by puttin _ in front of class name
class _MyAppState extends State<MyApp> { 
  
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme : ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode, 
      home: Home(
        isDarkMode: _themeMode == ThemeMode.dark, 
        onToggleTheme: _toggleTheme,
        ),
    );
  }
}