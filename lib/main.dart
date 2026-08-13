import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:viacepapp/screen/home_screen.dart';

void main() {
  runApp(ViaCepApp());
}

class ViaCepApp extends StatelessWidget {
  const ViaCepApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Consulta CEP",
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
