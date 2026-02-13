import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  final String title;
  final int value;
  const Counter({super.key, required this.title, required this.value});

  @override
  State<Counter> createState() => _Counter();
}

class _Counter extends State<Counter> {
  int i = 0;

  @override
  void initState() {
    super.initState();
    i = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('I = $i'),
        ElevatedButton(
          onPressed: () => setState(() {
            i++;
          }),
          child: Text('${widget.title}'),
        ),
      ],
    );
  }
}
