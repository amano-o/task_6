import 'package:flutter/material.dart';
import 'package:task_6/home.dart';
import 'package:task_6/login.dart';
import 'package:task_6/valid.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  TextEditingController _emailcontroll = TextEditingController();
  TextEditingController _passcontroll = TextEditingController();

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
              Text(
                'Welcome !',
                style: TextStyle(fontWeight: .bold, fontSize: 30),
              ),
              Text(
                'Sign in to continue',
                style: TextStyle(color: Colors.grey[500], fontSize: 20),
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
                alignment: .bottomRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text('Forgot Password?'),
                ),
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
                    'LOGIN',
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
                  Expanded(child: Divider(thickness: 2, endIndent: 5)),
                  Text('Or Social Media Login'),
                  Expanded(child: Divider(thickness: 2, indent: 5)),
                ],
              ),
              Row(
                mainAxisAlignment: .center,
                spacing: 10,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.grey,

                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 25,
                      child: Icon(
                        Icons.g_mobiledata,
                        color: Colors.deepOrange,
                        size: 40,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.grey,

                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 25,
                      child: Icon(
                        Icons.facebook,
                        color: Colors.lightBlue,
                        size: 40,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.grey,

                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 25,
                      child: Icon(Icons.apple, color: Colors.black, size: 40),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text("Don't have an account ?"),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    },
                    child: Text('Sign Up'),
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
