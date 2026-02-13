import 'package:flapp/secondPage.dart';
import 'package:flutter/material.dart';

class Firstpage extends StatelessWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text("press to go forward"),
            SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () => {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SecondPage()),
                ),
              },
              //              child: Row(
              //                mainAxisSize: MainAxisSize.min,
              //                children: [Text("Go"), Icon(Icons.arrow_right)],
              //              ),
              icon: Icon(Icons.arrow_right),
              label: Text("Go a", style: TextStyle(color: Colors.white54)),
            ),
          ],
        ),
      ),
    );
  }
}
