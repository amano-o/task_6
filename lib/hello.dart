import 'package:flutter/material.dart';
import 'package:task_6/login.dart';
import 'package:task_6/signup.dart';

class Hello extends StatelessWidget {
  const Hello({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            spacing: 10,
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              // Image.asset('assets/image.png'),
              Icon(Icons.map, color: Colors.deepPurple, size: 160),
              Text(
                'Hello !',
                style: TextStyle(fontWeight: .bold, fontSize: 30),
              ),
              Text(
                'Best Place to write life stories and share your journey experiences',
                style: TextStyle(color: Colors.grey[500], fontSize: 20),
                textAlign: .center,
              ),
              MaterialButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                },

                color: Color(0xff683AB7),
                height: 40,
                minWidth: .infinity,
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Login',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
              SizedBox(
                width: .infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Signin()),
                    );
                  },

                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                      side: BorderSide(width: 2, color: Colors.deepPurple),
                    ),
                  ),

                  child: Text(
                    'Sign in',
                    style: TextStyle(color: Colors.deepPurple, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
