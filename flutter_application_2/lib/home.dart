import 'package:flutter/material.dart';
import 'package:flutter_application_2/nav.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Nav(),
      appBar: AppBar(
        title: Text('data'),
      ),
      body: Title(
        color: Colors.blue,
       child: SafeArea(child: Column(children: [
            // แทน AppBar แบบ custom
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.blue,
              width: double.infinity,
              child: const Text(
                "🏠 Home Page",
                style: TextStyle(fontSize: 22, color: Colors.white),
              ),
            ),

            // เนื้อหาหลัก
            Expanded(
              child: Center(
                child: ElevatedButton(
                  onPressed: () {
                    debugPrint("คุณกดปุ่ม Home แล้ว");
                  },
                  child: const Text("กดที่นี่ 🚀"),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}
    
       