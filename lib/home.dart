import 'package:flutter/material.dart';
import 'package:task_6/hello.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("Home", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(
              "👋\n You Are In!",
              textAlign: .center,
              style: TextStyle(fontWeight: .bold, fontSize: 30),
            ),
            MaterialButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Hello()),
                );
              },
              child: Row(
                mainAxisAlignment: .center,
                children: [Icon(Icons.login), Text('LogOut')],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
