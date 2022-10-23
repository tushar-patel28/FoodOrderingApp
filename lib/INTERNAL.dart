import 'package:flutter/material.dart';

import 'my_text_field.dart';
class internal extends StatefulWidget {
  const internal({Key? key}) : super(key: key);

  @override
  State<internal> createState() => _internalState();
}

class _internalState extends State<internal> {
  TextEditingController Username = TextEditingController();
  TextEditingController Phonenumber = TextEditingController();
  TextEditingController Email = TextEditingController();


  @override
  Widget build(BuildContext context) {
    //return Container();
    return Scaffold(
      body: SafeArea(

        child: Container(
          color: Colors.black,
          margin: EdgeInsets.symmetric(vertical: 50),
          child: ListView(
            // crossAxisAlignment: CrossAxisAlignment.start,
            //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                'Activity',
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
                      controller: Username,
                      obscureText: false,
                      hintText: 'Username',
                    ),
                    MyTextField(
                        controller: Phonenumber,
                        obscureText: false,
                        hintText: 'Phone number'),
                    MyTextField(
                        controller: Email,
                        obscureText: false,
                        hintText: 'Email'),

                  ],
                ),
              ),
              SizedBox(height: 50,),
              SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    SizedBox(
                      width: 10,
                    ),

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
