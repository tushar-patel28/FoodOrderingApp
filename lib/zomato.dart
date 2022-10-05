import 'package:flutter/material.dart';

class zomato extends StatefulWidget {
  const zomato({Key? key}) : super(key: key);

  @override
  State<zomato> createState() => _zomatoState();
}

class _zomatoState extends State<zomato> {
  @override
  Widget build(BuildContext context) {
    // return Container();
    return Scaffold(
      body: Column(
        children: [
          Container(
            child: Image.asset(
              'images/image16.png',
              height: 350,
              width: 470,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 30,),
          Text('India \'s #1 food delivery ',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
          SizedBox(width: 90,),
          Text('and Dining App',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
          SizedBox(height: 30,),

          Row(
            children: [
              Expanded(
                  child: Divider(
                    color: Colors.grey.shade500,
                    height: 36,
                  )),
              SizedBox(width: 20,),
              Text('login or sign up',style: TextStyle(fontSize: 18,color: Colors.grey),),
              SizedBox(width: 20,),
              Expanded(
                  child: Divider(
                    color: Colors.grey.shade500,
                    height: 36,
                  )),
            ],
          ),
          SizedBox(height: 20,),
          Container(
            height: 20,
              width: 50,
              decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15)),color: Colors.grey.shade200,


    ),
            child: Row(
              children: [
                Image.asset('images/image7.png'),
                SizedBox(width: 90,),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
