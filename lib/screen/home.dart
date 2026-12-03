import 'package:flutter/material.dart';
import '../components/block.dart';
import '../components/mood_selector.dart';
import '../components/button.dart';
import '../components/text_area.dart';

class Home extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;

  const Home(
    {super.key,
    required this.isDarkMode, 
    required this.onToggleTheme
    });

  void doSomething(String message) {
    debugPrint('Hello! $message');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            doSomething('YOW!');
          },
          icon: const Icon(Icons.admin_panel_settings),
        ),
        title: const Center(child: Text("My first App")),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage('assets/images/cat_silly.webp'),
              ),
              const SizedBox(height: 16),
              const Text(
                'Fyrahhhhh',
                style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D2B6B),
                )
              ),
              const SizedBox(height: 8),

              //Mood selector
              const MoodSelector(),
              const SizedBox(height: 10,),
              
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.school, color: Colors.white, size: 18),
                    SizedBox(width: 6),
                    Text(
                    "Student",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                  ],
                ),
            ),
            const SizedBox(height: 30),
            const Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Block(
                      "How Are You?",
                      "assets/images/cat_silly.webp",
                      colour: Colors.green,
                      number: 19,
                    ),
                  ),
                  Expanded(
                    child: Block(
                      "Im fine.",
                      "assets/images/cat_silly.webp",
                      colour: Colors.blue,
                    ),
                  ),
                  Expanded(
                    child: Block(
                      "OK BYEEEE!!!",
                      "assets/images/cat_silly.webp",
                      colour: Colors.red,
                      number: 123,
                    ),
                  ),
                ],
              ),
            ),
         ] ),
        ),
      ),
    );
  }
}