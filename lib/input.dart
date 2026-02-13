import 'package:flutter/material.dart';

class Input extends StatefulWidget {
  const Input({super.key});

  @override
  State<Input> createState() => _inputState();
}

class _inputState extends State<Input> {
  String name = "";

  void setText(String s) {
    setState(() {
      name = s;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          onChanged: (value) => setText(value),
          decoration: InputDecoration(
            label: Text("Write you name here"),
            icon: Icon(Icons.person),
          ),
        ),
        SizedBox(height: 30),
        Text('welcome $name'),
      ],
    );
  }
}
