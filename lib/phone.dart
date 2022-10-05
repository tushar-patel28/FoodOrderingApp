import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MyPhone extends StatefulWidget {
  const MyPhone({Key? key}) : super(key: key);
  static String verify="";
  @override
  State<MyPhone> createState() => _MyPhoneState();
}

class _MyPhoneState extends State<MyPhone> {
  TextEditingController countryController = TextEditingController();
  var phone="";
  @override
  void initState() {
    // TODO: implement initState
    countryController.text = "+91";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          (Container(
                child: Image.asset('images/image6.png',
                    height: 300, width: 500, fit: BoxFit.cover),
              )),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Charusat\'s #1 Food Ordering App',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(
                height: 10,
              ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(
                width: 15,
              ),
              Expanded(
                  child: Divider(
                    color: Colors.grey.shade500,
                    height: 36,
                  )),
              SizedBox(
                width: 15,
              ),
              Text('Login or sign up',
                  style: TextStyle(
                      fontSize: 25,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.bold)),
              SizedBox(
                width: 15,
              ),
              Expanded(
                  child: Divider(
                    color: Colors.grey.shade500,
                    height: 36,
                  )),
              SizedBox(
                width: 15,
              ),
            ],
          ),
              SizedBox(
                height: 5,
              ),
              Container(
                height: 55,
                decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.grey),
                    borderRadius: BorderRadius.circular(10)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    SizedBox(
                      width: 40,
                      child: TextField(
                        controller: countryController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Text(
                      "|",
                      style: TextStyle(fontSize: 33, color: Colors.grey),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                        child: TextField(
                          onChanged: (value){
                            phone=value;
                          },
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Phone",
                      ),
                    ))
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        primary: Colors.orange.shade400,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20))),
                    onPressed: () async{
                      await FirebaseAuth.instance.verifyPhoneNumber(
                        phoneNumber: '${countryController.text + phone}',
                        verificationCompleted: (PhoneAuthCredential credential) {},
                        verificationFailed: (FirebaseAuthException e) {},
                        codeSent: (String verificationId, int? resendToken) {
                          MyPhone.verify=verificationId;
                          Navigator.pushNamed(context, 'verify');
                        },
                        codeAutoRetrievalTimeout: (String verificationId) {},
                      );
                      //Navigator.pushNamed(context, 'verify');
                    }, child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Continue',style: TextStyle(fontSize: 22),),
                    SizedBox(
                      width: 30,
                    ),

                  ],
                ),
                )
              ),

          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(
                width: 15,
              ),
              Expanded(
                  child: Divider(
                    color: Colors.grey.shade500,
                    height: 36,
                  )),
              SizedBox(
                width: 15,
              ),
              Text('or',
                  style: TextStyle(
                      fontSize: 25,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.bold)),
              SizedBox(
                width: 15,
              ),
              Expanded(
                  child: Divider(
                    color: Colors.grey.shade500,
                    height: 36,
                  )),
              SizedBox(
                width: 15,
              ),
            ],
          ),
          SizedBox(height: 4,),
          SizedBox(width: 50,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('images/image8.png',
                  height: 40, width: 50, fit: BoxFit.cover),
              SizedBox(width: 70,),
              Image.asset('images/image11.png',
                  height: 40, width: 50, fit: BoxFit.cover),
              SizedBox(width: 10,),
              //Icon(Icons.more_horiz_outlined,size: 50,)
            ],
          ),
          SizedBox(height: 75,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('By continuing, you agree to our',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.grey.shade700),),

            ],
          ),
          SizedBox(height: 8,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Terms of Service',style: TextStyle(fontSize: 15),),
              SizedBox(width: 20,),Text('Privacy Policy',style: TextStyle(fontSize: 15),),SizedBox(width: 20,),Text('Content Polices',style: TextStyle(fontSize: 15),),
            ],
          )



        ],
      ),
    );
    //return Container();
  }
}
