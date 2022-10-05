import 'package:flutter/material.dart';
import 'package:siyaa/siyaapp4.dart';
import 'package:siyaa/siyaapp6.dart';
import 'package:siyaa/siyapage5.dart';

class siyaapp7 extends StatefulWidget {
  const siyaapp7({Key? key}) : super(key: key);

  @override
  State<siyaapp7> createState() => _siyaapp7State();
}

class _siyaapp7State extends State<siyaapp7> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Yogi Food Corner ',
          style: TextStyle(color: Colors.black, fontSize: 22),
        ),
        leading: TextButton(
          onPressed: () {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => siyaapp5()));
          },
          child: Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: 27,
          ),
        ),
      ),
      body: ListView(children: [
        VerticalDivider(
          color: Colors.black,
          //color of divider
          width: 10,
          //width space of divider
          thickness: 10,
          //thickness of divier line
          indent: 10,
          //Spacing at the top of divider.
          endIndent: 10, //Spacing at the bottom of divider.
        ),
        Text(
          'Your Order',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 20,
        ),
        Row(
          children: [
            Icon(Icons.fastfood),
            SizedBox(
              width: 10,
            ),
            Text(
              'Veg Sandwich',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(
              width: 130,
            ),
            Container(
              height: 40,
              width: 100,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                  color: Colors.pink.shade50,
                  border: Border.all(color: Colors.red),
                  borderRadius: BorderRadius.circular(5)),
              child: Row(
                children: [
                  Text('-'),
                  SizedBox(
                    width: 20,
                  ),
                  Text('1'),
                  SizedBox(
                    width: 20,
                  ),
                  Text('+'),
                ],
              ),
            ),
          ],
        ),
        SizedBox(
          width: 20,
        ),
        Row(
          children: [
            SizedBox(
              width: 35,
            ),
            Text(
              'Rs. 100',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(
              width: 260,
            ),
            Text(
              'Rs. 100',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(
          height: 20,
        ),
        Row(
          children: [
            Icon(
              Icons.add,
              color: Colors.red,
            ),
            SizedBox(
              width: 20,
            ),
            Text(
              'Add more items',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(
          height: 20,
        ),
        Container(
          height: 50,
          width: 100,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
              color: Colors.grey.shade200,
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(5)),
          child: Row(
            children: [
              Text(
                'Grand Total',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(
                width: 200,
              ),
              Text(
                'Rs. 90.0',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Container(
          height: 90,
          width: 100,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(5)),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    color: Colors.red,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    'Pick up',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Row(
                children: [
                  Icon(Icons.access_alarm),
                  SizedBox(width: 10,),
                  Text('20-25 mins',style: TextStyle(fontWeight: FontWeight.bold),),
                ],
              ),
            ],
          ),


        ),
        SizedBox(height: 10,),
        TextButton(onPressed: () {
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => siyaapp5()));
        },
          child: Container(
            height: 70,
            width:370,
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
                color: Colors.red.shade300,
                borderRadius: BorderRadius.circular(5)),
            child: Row(
              children: [
                SizedBox(width: 120,),
                Text(' Online Payment',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),)
              ],
            ),
          ),
        ),
        SizedBox(height:15 ,),
        Text('Cancellation Policy',style: TextStyle(fontWeight: FontWeight.bold),),

        SizedBox(height: 15,),
        Text('100% cancellation fee will be applicable if the order has been cancelled within 5 minutes of the order.'),



      ]),
    );
  }
}
