import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:siyaa/homepagef.dart';
import 'package:siyaa/my_text_field.dart';

class Loginpagef extends StatefulWidget {
  const Loginpagef({Key? key}) : super(key: key);

  @override
  State<Loginpagef> createState() => _LoginpagefState();
}

class _LoginpagefState extends State<Loginpagef> {
  GlobalKey<ScaffoldState> globalKey = GlobalKey<ScaffoldState>();
  TextEditingController Email = TextEditingController();
  TextEditingController Password = TextEditingController();
  FirebaseAuth? auth;

  @override
  void initState() {
    super.initState();
    auth = FirebaseAuth.instance;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
            onPressed: () {}),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 170),
              child: Text(
                'Login',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 35,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Column(
              children: [
                MyTextField(
                    controller: Email, hintText: 'Email', obscureText: false),
                // textField(
                //     iconColor: Colors.white,
                //     hintText: 'username',
                //     icon: Icons.person),
                SizedBox(
                  height: 30,
                ),
                MyTextField(
                    controller: Password,
                    hintText: 'Password',
                    obscureText: true),
                // textField(
                //     iconColor: Colors.white,
                //     hintText: 'password',
                //     icon: Icons.lock),
              ],
            ),
            Container(
              width: 180,
              height: 60,
              child: RaisedButton(
                color: Colors.red,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
                onPressed: () {
                  validate();
                },
                child: TextButton(
                    onPressed: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (context) => homepagef()));
                    },
                    child: Text(
                      'Continue',
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    )),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Newuser',
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  '?',
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  'Register now',
                  style: TextStyle(color: Colors.red),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  void validate() {
    String message = '';
    if (Email.text.trim() == '') {
      message = 'Please enter Email';
    } else if (Password.text.trim() == '') {
      message = 'Please enter Password';
    } else {
      /*setState(() {
        loading = true;
      });*/
      //If the form is proper then this condition will be called for registration process
      loginAuth();
    }

    if (message != '') {
      final snackBar = SnackBar(content: Text(message));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Future loginAuth() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    try {
      final User? user = (await auth?.signInWithEmailAndPassword(
        email: Email.text.trim(),
        password: Password.text.trim(),
      ))!
          .user;

      if (user != null) {
        print('Login Complete');
      }
    } on FirebaseAuthException catch (e) {
      print("Exception: ${e.code}");
      if (e.code == 'weak-password') {
        globalKey.currentState!.showSnackBar(
          SnackBar(
            content: Text("The password provided is too weak."),
          ),
        );
      } else if (e.code == 'email-already-in-use') {
        globalKey.currentState!.showSnackBar(
          SnackBar(
            content: Text("The account already exists for that email"),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
