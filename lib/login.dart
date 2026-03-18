import 'package:flutter/material.dart';
import 'package:task_6/home.dart';
import 'package:task_6/signup.dart';
import 'package:task_6/valid.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController _emailcontroll = TextEditingController();
  TextEditingController _passcontroll = TextEditingController();
  TextEditingController _usercontroll = TextEditingController();

  GlobalKey<FormState> _key = GlobalKey<FormState>();
  bool isvisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _key,
          child: Column(
            crossAxisAlignment: .start,
            spacing: 20,
            children: [
              Text('Hi !', style: TextStyle(fontWeight: .bold, fontSize: 30)),
              Text(
                'Create a new account',
                style: TextStyle(color: Colors.grey[500], fontSize: 20),
              ),
              TextFormField(
                controller: _usercontroll,
                validator: (value) => value!.isEmpty
                    ? 'Enter your name !'
                    : value.length < 3
                    ? "can't be less than 3 "
                    : null,
                decoration: InputDecoration(
                  label: Text('Username'),
                  prefixIcon: Icon(Icons.person_2_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: .none,
                  ),
                  fillColor: Colors.grey[200],
                  filled: true,
                ),
              ),
              TextFormField(
                controller: _emailcontroll,
                validator: (value) =>
                    value!.isValidEmail() ? null : 'Please, enter valid email',
                decoration: InputDecoration(
                  label: Text('Email'),
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: .none,
                  ),
                  fillColor: Colors.grey[200],
                  filled: true,
                ),
              ),
              TextFormField(
                controller: _passcontroll,
                validator: (value) => value!.length == 8
                    ? null
                    : 'Please, enter valid password w 8 chrachters',
                decoration: InputDecoration(
                  label: Text('Password'),
                  prefixIcon: Icon(Icons.lock_outline_rounded),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isvisible = !isvisible;
                      });
                    },
                    icon: Icon(
                      isvisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: .none,
                  ),
                  fillColor: Colors.grey[200],
                  filled: true,
                ),
                obscureText: isvisible,
              ),
              Align(
                alignment: .bottomCenter,
                child: ElevatedButton(
                  onPressed: () {
                    if (_key.currentState!.validate()) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Home()),
                      );
                    }
                  },
                  child: Text(
                    'SIGN UP',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),

                  style: ElevatedButton.styleFrom(
                    elevation: 6,
                    minimumSize: Size(.infinity, 50),
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Text('Already have an account ?'),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Signin()),
                      );
                    },
                    child: Text('Sign In'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
