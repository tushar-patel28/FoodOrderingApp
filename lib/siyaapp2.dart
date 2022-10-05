import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:siyaa/siyaapp3.dart';

class siyaapppage2 extends StatefulWidget {
  const siyaapppage2({Key? key}) : super(key: key);

  @override
  State<siyaapppage2> createState() => _siyaapppage2State();
}

class _siyaapppage2State extends State<siyaapppage2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 15,),
            Container(
              margin: EdgeInsets.symmetric(),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  color: Colors.grey.shade200),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    color: Colors.red.shade600,
                  ),
                  SizedBox(
                    width: 18,
                  ),
                  Text(
                    'Restuarant name or a dish...',
                    style: TextStyle(fontSize: 19),
                  ),
                  SizedBox(
                    width: 65,
                  ),
                  Icon(
                    Icons.mic,
                    color: Colors.red.shade600,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Chip(
                  label: Text(
                    'Sort',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
                SizedBox(
                  width: 15,
                ),
                Chip(
                  label: Text(
                    'Pure Veg',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
                SizedBox(
                  width: 15,
                ),
                Chip(
                  label: Text(
                    'Fast Delivery',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
                SizedBox(
                  width: 15,
                ),
                //Chip(label: Text('Great Offers',style: TextStyle(fontSize: 17),),),SizedBox(width: 15,),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.grey.shade200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PURE VEG RESTAURANT',
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Image.asset('images/image6.png',
                      height: 200, width: 400, fit: BoxFit.cover),
                  Row(
                    children: [
                      TextButton(onPressed: () {
                        Navigator.pushReplacement(context,
                            MaterialPageRoute(builder: (context) => siyaapp3()));
                      },child: Text('Yogi Food Corner',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),)),
                      SizedBox(width: 150,),
                      Chip(label: Row(
                        children: [
                          Text('4.0 ',style: TextStyle(fontSize: 19),),
                          Icon(Icons.star),
                        ],
                      )),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Sandwich, Italian, Strret Food',style: TextStyle(fontSize: 19,fontWeight: FontWeight.w400),),
                      Row(
                        children: [
                         // Icon(icon)
                          //Text('200 for one'),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Text('75+ orders placed from here recently',style: TextStyle(fontSize: 15),),
                ],
              ),
            )
          ],
        ),
      ),
    );
    //return Container();
  }
}
