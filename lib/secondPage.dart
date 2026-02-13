import 'package:flapp/Count.dart';
import 'package:flapp/input.dart';
import 'package:flapp/thirdPage.dart';
import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Second Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text("Go backward"),
            ElevatedButton.icon(
              onPressed: () => {Navigator.pop(context)},
              //              child: Row(
              //                mainAxisSize: MainAxisSize.min,
              //                children: [Icon(Icons.arrow_left), Text("Back")],
              //              ),
              icon: const Icon(Icons.arrow_left),
              label: const Text("Back"),
            ),
            SizedBox(height: 50),
            Counter(title: "Increament", value: 12),
            Input(),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Thirdpage()),
              ),
              child: Text("Go to third page"),
            ),
          ],
        ),
      ),
    );
  }
}
