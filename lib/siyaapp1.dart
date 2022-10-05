import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:siyaa/siyaapp2.dart';

class appsiya extends StatefulWidget {
  const appsiya({Key? key}) : super(key: key);

  @override
  State<appsiya> createState() => _appsiyaState();
}

class _appsiyaState extends State<appsiya> {
  TextEditingController countryController = TextEditingController();
  var phone="";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          (Container(
            child: Image.asset('images/image6.png',
                height: 300, width: 500, fit: BoxFit.cover),
          )),
          SizedBox(
            height: 30,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Charusat\'s #1 Food Ordering App',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 30),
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
            //width: 30,
          ),
          ClipRRect(
            child: Container(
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
          ),
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),color: Colors.orange.shade400
            ),
            //height: 80,
            // width: 80,
            //color: Colors.grey.shade200,
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (context) => siyaapppage2()));
                    },child: Text('Continue',style: TextStyle(fontSize: 22,color: Colors.black),)),
                SizedBox(
                  width: 30,
                ),

              ],
            ),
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
              SizedBox(width: 20,),Text('Privacy Policy',style: TextStyle(fontSize: 15),),SizedBox(width: 20,),Text('Content Policies',style: TextStyle(fontSize: 15),),
            ],
          )



        ],
      ),
    );
    //return Container();
  }
}
