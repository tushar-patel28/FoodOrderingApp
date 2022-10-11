import 'package:flutter/material.dart';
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
  @override


  Future loginAuth() async{

  }


  Widget build(BuildContext context) {




  // Widget textField(
  //     {required String hintText,
  //     required IconData icon,
  //     required Color iconColor}) {
  //   return TextFormField(
  //     decoration: InputDecoration(
  //         prefixIcon: Icon(
  //           icon,
  //           color: iconColor,
  //         ),
  //         hintText: hintText,
  //         hintStyle: TextStyle(color: Colors.white),
  //         enabledBorder: UnderlineInputBorder(
  //             borderSide: BorderSide(
  //           color: Colors.grey,
  //         ))),
  //   );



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
                    color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
              ),
            ),
            Column(
              children: [
                MyTextField(
                    controller: Email, hintText: 'email', obscureText: false),
                // textField(
                //     iconColor: Colors.white,
                //     hintText: 'username',
                //     icon: Icons.person),
                 SizedBox(height: 30,),
                MyTextField( controller: Password, hintText: 'password', obscureText: true),
                // textField(
                //     iconColor: Colors.white,
                //     hintText: 'password',
                //     icon: Icons.lock),
              ],
            ),
            Container(
              width: 200,
              height: 60,
              child: RaisedButton(
                color: Colors.red,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
                onPressed: () {},
                child: Text(
                  'Login',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Newuser',style: TextStyle(color: Colors.grey),),
                Text('Register now',style: TextStyle(color: Colors.red),)
              ],
            )
          ],
        ),
      ),
    );
  }
}
