import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:siyaa/siyaapp2.dart';

class appsiya extends StatefulWidget {
  const appsiya({Key? key}) : super(key: key);

  @override
  State<appsiya> createState() => _appsiyaState();
}

class _appsiyaState extends State<appsiya> {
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
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),color: Colors.grey.shade200
              ),
              //height: 80,
              // width: 80,
              //color: Colors.grey.shade200,
              margin: EdgeInsets.all(12),
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 30,
                  ),
                  Image.asset('images/image7.png',
                      height: 25, width: 50, fit: BoxFit.cover),
                  Icon(
                    Icons.arrow_drop_down_sharp,
                    size: 40,
                  ),
                  SizedBox(width: 20,),
                  Text('+91',style: TextStyle(fontSize: 25),),
                  SizedBox(width: 10,),
                  Text('Enter Mobile Number',style: TextStyle(color: Colors.grey.shade700,fontSize: 18),),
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
