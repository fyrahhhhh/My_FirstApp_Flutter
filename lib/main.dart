import "package:flutter/material.dart";

void main() {
  runApp(const Catbox());

}
class Catbox extends StatelessWidget  {
 const Catbox ({super.key});
 void doSomething(String name) {
    debugPrint('Hello, $name!');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              doSomething("YOW!");
            },
          icon: const Icon(Icons.admin_panel_settings),
        ),
        title: const Text("My first app"),
      ),
     body : Center(
      child: Column(
        children: [
          const SizedBox(height: 50,),
          ClipOval(
                child: Image.asset(
                  'assets/images/cat_silly.webp',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 50),
              const Text(
                "Fyrahhhhh",
                style: TextStyle(
                  color: Color.fromARGB(255, 6, 6, 97),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 10),
            Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(3),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.school, size: 18, color: Colors.white),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      "Student",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,),
                    ),
                  ],
                ),
              ),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: const BoxDecoration(
                        color: Colors.yellowAccent,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset('assets/images/cat_silly.webp', width: 30),
                          const SizedBox(height: 10),
                          const Text("How are you?"),
                          const SizedBox(height: 10),
                          const Text("Am fine, thank you!"),
                        ],
                      ),
                    ),
            ],
          ),
        ),
        ],
      ),
    ),
  ),
);
  }
}