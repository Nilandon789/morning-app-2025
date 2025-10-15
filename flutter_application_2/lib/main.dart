import 'package:flutter/material.dart';
import 'package:flutter_application_2/about_us.dart';
import 'package:flutter_application_2/change_color.dart';
import 'package:flutter_application_2/home.dart';


void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    initialRoute: '/',
    routes: {
      '/':(context) => const HomePage(),
      '/about':(context) => const About(),
      '/change_color':(context) => const ChangeColor(),
    },
     );  
  }
}