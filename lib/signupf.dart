import 'package:flutter/material.dart';

import 'my_text_field.dart';

class Signup extends StatefulWidget {
  //const Signup({Key? key}) : super(key: key);

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController Firstname=TextEditingController();TextEditingController LastName=TextEditingController();TextEditingController Email=TextEditingController();
  TextEditingController Password = TextEditingController();
  GlobalKey<ScaffoldState> globalKey = GlobalKey<ScaffoldState>();

  //@override
  //Future<Widget> build(BuildContext context) async {
    //return Container();
  void validation(){
    if(Firstname.text.trim().isEmpty||Firstname.text.trim()==null){
      var showSnackBar = globalKey.currentState?.showSnackBar(SnackBar(content: Text('firstname is empty')));
      return;
    }

    if(Email.text.trim().isEmpty||Email.text.trim()==null){
      var showSnackBar = globalKey.currentState?.showSnackBar(SnackBar(content: Text('firstname is empty')));
      return;
    }
    if(Password.text.trim().isEmpty||Password.text.trim()==null){
      var showSnackBar = globalKey.currentState?.showSnackBar(SnackBar(content: Text('firstname is empty')));
      return;
    }

  }



  Widget button ({required String buttonName, required Color color, required Color textColor, required Null Function() ontap}){
    return Container(
      width: 120,
      child: RaisedButton(
          color: color,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30)),
          child: Text(
            buttonName,
            style: TextStyle(fontSize: 20,color: textColor),
          ),
          onPressed: () {}),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                'Sign Up',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold),
              ),
              Container(
                height: 300,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyTextField(
                      controller: Firstname,
                      obscureText: false,hintText: 'firstname',),
                    MyTextField(controller: LastName,obscureText: false,hintText: 'lastname'),
                    MyTextField(controller: Email, obscureText: false,hintText: 'Email'),
                    MyTextField(controller: Password, obscureText:true,hintText: 'Password'),

                  ],
                ),
              ),
              SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    button(
                        ontap: (){
                          validation();
                        } ,buttonName: 'cancel', color: Colors.grey,textColor: Colors.black),
                    SizedBox(width: 10,),
                    button(
                      ontap: (){validation();},
                        buttonName: 'register', color: Colors.red,textColor: Colors.white),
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
