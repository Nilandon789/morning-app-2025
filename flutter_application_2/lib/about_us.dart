import 'package:flutter/material.dart';


class About extends StatelessWidget {
  const About ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('about'),backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text("dog"),
           Image.asset('assets/images/si.jpg',height:300,width: double.infinity,),
           Image.asset('assets/images/minecraft.png',height:300),
           Image.asset('assets/images/sigmacat.jpeg',height:300),
           Image.asset('assets/images/Sigma.jpg',height:300),
           Image.asset('assets/images/tiger.jpeg',height:300),
           ]
        ),
      ),
    );
  }
}