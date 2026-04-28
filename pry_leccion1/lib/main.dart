import 'package:flutter/material.dart';
import 'view/serie_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Serie Numérica',
      home: const SeriePage(),
    );
  }
}