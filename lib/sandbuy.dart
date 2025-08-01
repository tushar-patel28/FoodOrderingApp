import 'package:flutter/material.dart';
import 'package:siyaa/sandwich.dart';
import 'package:siyaa/checkout.dart';
class sandbuy extends StatefulWidget {
  const sandbuy({Key? key}) : super(key: key);

  @override
  State<sandbuy> createState() => _sandbuyState();
}

class _sandbuyState extends State<sandbuy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //crossAxisAlignment: CrossAxisAlignment.start,

              Image.asset('images/image12.png',
                  height: 200, width: 415, fit: BoxFit.cover),
              SizedBox(height: 10,),
              Row(
                children: [
                  Icon(Icons.fastfood),
                  SizedBox(width: 10,),
                  Text('Bestseller'),
                ],
              ),
              SizedBox(height: 10,),
              Text('Veg Grilled Sandwich',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),),
              SizedBox(height: 10,),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star, color: Colors.green[500]),
                  Icon(Icons.star, color: Colors.green[500]),
                  Icon(Icons.star, color: Colors.green[500]),
                  Icon(Icons.star, color: Colors.green[500]),
                  const Icon(Icons.star, color: Colors.black),
                ],
              ),
              SizedBox(height: 15,),
              Text('A classic Veg Grilled Sandwich. Cant go wrong',style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold),),
              SizedBox(height: 30,),
            //  Text('Veg Sandwich',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
             // SizedBox(height: 10,),
              Text('Chef special aloo matar masala,vegeatbles,butter,green chutney and topping of sev',style: TextStyle(fontSize: 15),),
              SizedBox(height: 290,),
              Row(
                children: [
                  Container(
                    height: 50,
                    width: 100,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                        color: Colors.pink.shade50,border: Border.all(color: Colors.red),
                        borderRadius: BorderRadius.circular(5)),
                    child: Row(
                      children: [
                        Text('-',style: TextStyle(fontSize: 14),),
                        SizedBox(width: 20,),
                        Text('1',style: TextStyle(fontSize: 14),),
                        SizedBox(width: 20,),
                        Text('+',style: TextStyle(fontSize: 14),),
                      ],
                    ),
                  ),
                  SizedBox(width: 150,),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (context) => checkout()));
                    },
                    child: Container(
                      height: 50,
                      width: 140,
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                          color: Colors.red.shade300,border: Border.all(color: Colors.red),
                          borderRadius: BorderRadius.circular(5)),
                      child: Row(
                        children: [
                          TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(context,
                                    MaterialPageRoute(builder: (context) => checkout()));
                              },
                              child: Text('Add item Rs.80',style: TextStyle(fontSize: 14,color: Colors.black),)),

                        ],
                      ),
                    ),
                  ),

                ],

              ),
              SizedBox(width: 30,),



            ],
          ),
        ],
      ),

    );
    //return Container();
  }
}
