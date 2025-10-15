import 'package:flutter/material.dart';
import 'package:flutter_application_2/nav.dart';

class ChangeColor extends StatefulWidget {
  const ChangeColor({super.key});

  @override
  State<ChangeColor> createState() => _ChangeColorState();
}

class _ChangeColorState extends State<ChangeColor> {
  final List<Color> colors = [Colors.red,Colors.blue,Colors.green];
  int currentIndex =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Nav(),
      appBar: AppBar(
        backgroundColor: colors[currentIndex],
        title: Text("chang color"),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              currentIndex =(currentIndex + 1) % colors.length;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(seconds: 1),
          width: 200,
          height: 200,
          color: colors[currentIndex],
          ),
        ),
      ),
    );
  }
}