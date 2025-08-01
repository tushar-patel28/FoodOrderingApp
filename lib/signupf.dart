import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siyaa/finallogin.dart';
import 'package:siyaa/homepagef.dart';

import 'my_text_field.dart';

class Signup extends StatefulWidget {
  //const Signup({Key? key}) : super(key: key);

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  bool loading = false;

  //RegExp regExp = RegExp(Signup.pattern);
  TextEditingController Firstname = TextEditingController();
  TextEditingController LastName = TextEditingController();
  TextEditingController Email = TextEditingController();
  TextEditingController Password = TextEditingController();
  GlobalKey<ScaffoldState> globalKey = GlobalKey<ScaffoldState>();
  FirebaseAuth? auth;

  @override
  void initState() {
    super.initState();
    auth = FirebaseAuth.instance;
  }

  Future sendData() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    try {
      final User? user = (await auth?.createUserWithEmailAndPassword(
        email: Email.text.trim(),
        password: Password.text.trim(),
      ))!
          .user;

      if (user != null) {
        print('User: $user');
        setState(() {
          db.collection('userData').get().then((value) {
            int listSize = value.docs.length;
            db.collection('userData').doc((listSize + 1).toString()).set({
              'Firstname': Firstname.text.trim(),
              'LastName': LastName.text.trim(),
              'Email': Email.text.trim(),
              'Password': Password.text.trim(),
            }).whenComplete(() async {
              /*SharedPreferences prefs = await SharedPreferences.getInstance();
            //Prefs to check if user is logged in or not on next launch
            prefs.setBool("userLoginPref", true);*/
              print('Signup Complete');

              //Navigate to Homepage
              /*Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => homepagef()));*/
            });
          });
        });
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

  //Making a function for check purpose only
  void checkSendData() {
    FirebaseFirestore db = FirebaseFirestore.instance;

    db.collection('userData').get().then((value) {
      int listSize = value.docs.length;
      db.collection('userData').doc((listSize + 1).toString()).set({
        'Firstname': 'Check',
        'LastName': '124',
        'Email': 'abc@gmail.com',
        'Password': '123456',
      }).whenComplete(() async {
        print('Signup Complete');
      });
    });
  }

  void validation() {
    String message = '';
    if (Firstname.text.trim() == '') {
      message = 'Please enter First name';
    } else if (LastName.text.trim() == '') {
      message = 'Please enter Last name';
    } else if (Email.text.trim() == '') {
      message = 'Please enter Email';
    } else if (Password.text.trim() == '') {
      message = 'Please enter Password';
    } else {
      setState(() {
        loading = true;
      });
      //If the form is proper then this condition will be called for registration process
      sendData();
    }

    if (message != '') {
      final snackBar = SnackBar(content: Text(message));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Widget button(
      {required String buttonName,
      required Color color,
      required Color textColor,
      required VoidCallback onTap}) {
    return Container(
      width: 120,
      child: RaisedButton(
          color: color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          child: Text(
            buttonName,
            style: TextStyle(fontSize: 20, color: textColor),
          ),
          onPressed: onTap),
      //Here you haven't assigned the onTap method in the onPressed :)
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: globalKey,
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 50),
          child: ListView(
            // crossAxisAlignment: CrossAxisAlignment.start,
            //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                'Sign Up',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 50,),
              Container(
                height: 300,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyTextField(
                      controller: Firstname,
                      obscureText: false,
                      hintText: 'First name',
                    ),
                    MyTextField(
                        controller: LastName,
                        obscureText: false,
                        hintText: 'Last name'),
                    MyTextField(
                        controller: Email,
                        obscureText: false,
                        hintText: 'Email'),
                    MyTextField(
                        controller: Password,
                        obscureText: true,
                        hintText: 'Password'),
                  ],
                ),
              ),
              SizedBox(height: 50,),
              SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    button(
                        onTap: () {
                          // validation();
                        },
                        buttonName: 'cancel',
                        color: Colors.grey,
                        textColor: Colors.black),
                    SizedBox(
                      width: 10,
                    ),
                    button(
                        onTap: () {
                          validation();
                          // checkSendData();
                          /*Navigator.pushReplacement(
                              context, MaterialPageRoute(builder: (context) => Loginpagef()));*/

                        },
                        buttonName: 'register',
                        color: Colors.red,
                        textColor: Colors.white),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
