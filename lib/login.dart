import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:siyaa/preferences.dart';
import 'package:siyaa/profile.dart';
import 'package:siyaa/sign.dart';

class login1 extends StatefulWidget {
  // final String? title;
  // final MaterialColor? color;

  const login1({Key? key /*, this.title, this.color*/
      })
      : super(key: key);

  @override
  State<login1> createState() => _login1State();
}

class _login1State extends State<login1> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = new TextEditingController();
  TextEditingController passController = new TextEditingController();
  FirebaseAuth? auth;

  @override
  void initState() {
    super.initState();
    auth = FirebaseAuth.instance;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(8.0).copyWith(top: 80),
          children: [
            Text(
              'Hello \nAgain!',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 100),
            TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                // hintText: 'Enter Email',
                labelText: 'Email',
                filled: true,
                fillColor: Colors.purple.shade50,
              ),
              controller: emailController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter email address';
                } else if (!RegExp(
                        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
                    .hasMatch(value)) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            SizedBox(height: 30),
            TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                // hintText: 'Enter Password',
                labelText: 'Password',
                filled: true,
                fillColor: Colors.purple.shade50,
              ),
              controller: passController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your password';
                }
                return null;
              },
            ),
            SizedBox(height: 30),
            /*Text(
              'Email',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Divider(color: Colors.grey, thickness: 2),
            // Icon(Icons.horizontal_rule),
            SizedBox(height: 55),
            Text(
              'Password',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),*/
            //Divider(color: Colors.grey, thickness: 2),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      setBoolPrefs(Preferences.loginPref, true);
                      Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (context) => profile1()));
                    } else {}
                  },
                  child: Text(
                    'Login',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(height: 70),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                        context, MaterialPageRoute(builder: (_) => sign1()));
                  },
                  child: Text(
                    'Register',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ),
                SizedBox(width: 110),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Forget Password',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    return Container();
  }
  void _signInWithEmailAndPassword() async {
    try {
      final User? user = (await auth?.signInWithEmailAndPassword(
        email: emailController.text,
        password: passController.text,
      ))!.user;
      if (user != null) {
        setState(() {
          setBoolPrefs("LoginPref", true);
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => profile1()));
          //_success = true;
          //_userEmail = user.email;
        });
      }
      else {
        setState(() {
          //_success = false;
        });
      }
    }
    catch (e) {
      print("Error: ${e.runtimeType}, $e");
      if (e is FirebaseAuthException) {
        if (e.code == 'wrong-password') {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('Invalid password or email')));
          /// `foo@bar.com` has alread been registered.
        }
      }
    }
  }
}
