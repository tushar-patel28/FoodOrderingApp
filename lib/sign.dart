import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:siyaa/login.dart';
import 'package:siyaa/preferences.dart';
import 'package:siyaa/profile.dart';

class sign1 extends StatefulWidget {
  const sign1({Key? key}) : super(key: key);

  @override
  State<sign1> createState() => _sign1State();
}

class _sign1State extends State<sign1> {
  final _formKey = GlobalKey<FormState>();
  String? title = "Create Account";
  TextEditingController nameController = new TextEditingController();
  TextEditingController emailController = new TextEditingController();
  TextEditingController passController = new TextEditingController();
  TextEditingController cPassController = new TextEditingController();
  bool passToggle = true, cPassToggle = true;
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
          padding: const EdgeInsets.all(8.0).copyWith(top: 100),
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => buttonTap(),
              child: Text(
                title!,
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 30),
            TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter Name',
                labelText: 'Name',
                filled: true,
                fillColor: Colors.purple.shade50,
              ),
              controller: nameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            SizedBox(height: 30),
            TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                //hintText: 'Enter your email address',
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
                hintText: 'Enter password',
                labelText: 'Password',
                filled: true,
                fillColor: Colors.purple.shade50,
                suffixIcon: GestureDetector(
                  onTapDown: (_) {
                    setState(() {
                      passToggle = false;
                    });
                  },
                  onTapUp: (_) {
                    setState(() {
                      passToggle = true;
                    });
                  },
                  child: Icon(passToggle
                      ? Icons.remove_red_eye
                      : Icons.remove_red_eye_outlined),
                ),
              ),
              obscureText: passToggle,
              controller: passController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your password';
                }
                return null;
              },
            ),
            SizedBox(height: 30),
            TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Confirm password',
                labelText: ' Confirm Password',
                filled: true,
                fillColor: Colors.purple.shade50,
                suffixIcon: GestureDetector(
                  onTapDown: (_) {
                    setState(() {
                      passToggle = false;
                    });
                  },
                  onTapUp: (_) {
                    setState(() {
                      passToggle = true;
                    });
                  },
                  child: Icon(passToggle
                      ? Icons.remove_red_eye
                      : Icons.remove_red_eye_outlined),
                ),
              ),
              obscureText: passToggle,
              controller: cPassController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Re-enter your password';
                } else if (value != passController.text) {
                  return 'Passwords doesn\'t match';
                }
                return null;
              },
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      register();

                      // setBoolPrefs(Preferences.loginPref, true);
                      //Navigator.pushReplacement(context,
                      // MaterialPageRoute(builder: (context) => profile1()));
                    } else {}
                  },
                  child: Text(
                    'Register',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => login1()));
                  },
                  child: Text(
                    'Login',
                    style: TextStyle(
                        fontSize: 25,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void register() async {
    var db = FirebaseFirestore.instance;
    try {
      final User? user = (await auth?.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passController.text,
      ))!
          .user;
      if (user != null) {
        setState(() {
          // _success = true;
          // _userEmail = user.email;
          // Create a new user with a first and last name
          final user = <String, dynamic>{
            "name": nameController.text.trim(),
            "email": emailController.text.trim(),
            "password": passController.text.trim(),
          };

// Add a new document with a generated ID
          db.collection("users").add(user).then((DocumentReference doc) =>
              print('DocumentSnapshot added with ID: ${doc.id}'));
          setBoolPrefs("LoginPref", true);
          setStringPrefs(Preferences.emailPref, emailController.text);
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => profile1()));
        });
      } else {
        setState(() {
          // _success = true;
        });
      }
    } catch (e) {
      print("Error: $e");
      if (e is FirebaseAuthException) {
        if (e.code == 'email-already-in-use') {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('User already exists, Try Logging in!')));

          /// `foo@bar.com` has alread been registered.
        }
      }
    }
  }

  void buttonTap() {
    print("Tapped!");
  }
}
