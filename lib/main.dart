import 'package:flapp/firstPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const TwoPageApp());
}

class TwoPageApp extends StatelessWidget {
  const TwoPageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "my page",
      home: const Firstpage(),
      //      debugShowCheckedModeBanner: false,
    );
  }
}
