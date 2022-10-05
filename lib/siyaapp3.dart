import 'package:flutter/material.dart';
import 'package:siyaa/siyaapp4.dart';

class siyaapp3 extends StatefulWidget {
  const siyaapp3({Key? key}) : super(key: key);

  @override
  State<siyaapp3> createState() => _siyaapp3State();
}

class _siyaapp3State extends State<siyaapp3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Icon(
            Icons.search,
            color: Colors.black,
            size: 27,
          ),
          SizedBox(
            width: 15,
          ),
          Icon(
            Icons.more_horiz_outlined,
            color: Colors.black,
            size: 27,
          )
        ],
        leading: Icon(
          Icons.arrow_back,
          color: Colors.black,
          size: 27,
        ),
      ),
      body: Column(
        children: [
          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Yogi Food Corner',
                  style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  ('Sandwich,Pizza,Fast Food'),
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Charusat,Changa',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey),
                ),
                Row(
                  children: [
                    Chip(
                      backgroundColor: Colors.grey.shade200,
                      label: Text('30 mins'),
                      avatar: Icon(Icons.alarm),
                    ),
                    SizedBox(
                      width: 18,
                    ),
                    Chip(
                      backgroundColor: Colors.green.shade200,
                      label: Text('Pure Veg'),
                      avatar: Icon(
                        Icons.energy_savings_leaf,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 70,
                  width: 420,
                  //margin: EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (context) => siyaapp4()));
                          },
                          child: Text(
                            'Sandwich',
                            style: TextStyle(fontSize: 22,color: Colors.black,fontWeight: FontWeight.bold),
                          )),
                      SizedBox(
                        width: 211,
                      ),
                      Icon(
                        Icons.arrow_drop_down_sharp,
                        size: 40,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 70,
                  width: 420,
                  //margin: EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Text(
                        'Recommended',
                        style: TextStyle(fontSize: 22,color: Colors.black,fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 175,
                      ),
                      Icon(
                        Icons.arrow_drop_down_sharp,
                        size: 40,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 70,
                  width: 420,
                  //margin: EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Text(
                        'Pizza',
                        style: TextStyle(fontSize: 22,color: Colors.black,fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 267,
                      ),
                      Icon(
                        Icons.arrow_drop_down_sharp,
                        size: 40,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 70,
                  width: 420,
                  //margin: EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Text(
                        'Puff',
                        style: TextStyle(fontSize: 22,color: Colors.black,fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 278,
                      ),
                      Icon(
                        Icons.arrow_drop_down_sharp,
                        size: 40,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 70,
                  width: 420,
                  //margin: EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Text(
                        'Wraps and burger',
                        style: TextStyle(fontSize: 22,color: Colors.black,fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 147,
                      ),
                      Icon(
                        Icons.arrow_drop_down_sharp,
                        size: 40,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 70,
                  width: 420,
                  //margin: EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Text(
                        'Frankie',
                        style: TextStyle(fontSize: 22,color: Colors.black,fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 247,
                      ),
                      Icon(
                        Icons.arrow_drop_down_sharp,
                        size: 40,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 70,
                  width: 420,
                  //margin: EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Text(
                        'Combos',
                        style: TextStyle(fontSize: 22,color: Colors.black,fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 235,
                      ),
                      Icon(
                        Icons.arrow_drop_down_sharp,
                        size: 40,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
