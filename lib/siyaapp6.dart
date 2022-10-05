import 'package:flutter/material.dart';

class siyaapp6 extends StatefulWidget {
  const siyaapp6({Key? key}) : super(key: key);

  @override
  State<siyaapp6> createState() => _siyaapp6State();
}

class _siyaapp6State extends State<siyaapp6> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,

        leading: Icon(
          Icons.arrow_back,
          color: Colors.black,
          size: 27,
        ),
        title: Text('Yogi Food Corner',style: TextStyle(color: Colors.black),),
      ),
      body: ListView(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Your Order',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              SizedBox(height: 20,),

              Row(
                children: [
                  Icon(Icons.fastfood),
                  SizedBox(width: 15,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Aloo Matar Sandwich'),
                      Text('Rs.80'),
                    ],
                  ),
                  SizedBox(width: 115,),
                  Container(
                    height: 50,
                    width: 100,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                        color: Colors.pink.shade50,border: Border.all(color: Colors.red),
                        borderRadius: BorderRadius.circular(5)),
                    child: Row(
                      children: [
                        Text('-'),
                        SizedBox(width: 20,),
                        Text('1'),
                        SizedBox(width: 20,),
                        Text('+'),
                      ],
                    ),
                  ),
                 // Text('+   Add more items'),

                ],

              ),
              SizedBox(width: 30,),
              Text('+   Add more items',style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.red),),
              SizedBox(height: 15,),
              Text('Item Total'),
              SizedBox(height: 15,),
              Row(
                children: [

                  Text('Taxes and Charges'),
                  Icon(Icons.arrow_drop_down_sharp),

                ],
              ),
              SizedBox(height: 15,),
              Text('Grand Total',style: TextStyle(fontWeight: FontWeight.bold),),
              SizedBox(height: 15,),
              Text('Your Details',style: TextStyle(fontWeight: FontWeight.bold),),
              SizedBox(height: 15,),
              Text('Siya Patel,9664822303'),
              SizedBox(height:15 ,),
              Text('Cancellation Policy',style: TextStyle(fontWeight: FontWeight.bold),),
              SizedBox(height: 15,),
              Text('100% cancellation fee will be applicable if the order has been cancelled within 5 minutes of the order.'),

              //SizedBox(height: ,)
            ],
          )
        ],
      ),
    );
    return Container();
  }
}
