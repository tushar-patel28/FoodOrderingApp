import 'package:flutter/material.dart';
import 'package:siyaa/siyapage5.dart';

class siyaapp4 extends StatefulWidget {
  const siyaapp4({Key? key}) : super(key: key);

  @override
  State<siyaapp4> createState() => _siyaapp4State();
}

class _siyaapp4State extends State<siyaapp4> {
  @override
  Widget build(BuildContext context) {
    //return Container();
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
      body: ListView(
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
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Text(
                        'Best in Sandwich',
                        style: TextStyle(fontSize: 22,color: Colors.black,fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 160,
                      ),
                      Icon(
                        Icons.arrow_drop_up_outlined,
                        size: 40,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Icon(Icons.ve)
                          TextButton(onPressed: () {
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (context) => siyaapp5()));
                          },

                            child: Text(
                              'Veg Sandwich Grilled',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold,color: Colors.black),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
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
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Rs.80',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10,),

                          Row(
                            children: [
                              Icon(Icons.favorite_border),
                              SizedBox(width: 10,),
                              Icon(Icons.shopping_cart),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(width: 110,),
                      Image.asset(
                        'images/image12.png',
                        height: 150,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 22,),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Icon(Icons.ve)
                          Text(
                            'Veg  Cheese Sandwich Grilled',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: 10,
                          ),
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
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Rs.120',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10,),

                          Row(
                            children: [
                              Icon(Icons.favorite_border),
                              SizedBox(width: 10,),
                              Icon(Icons.shopping_cart),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(width: 40,),
                      Image.asset(
                        'images/image13.png',
                        height: 150,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 22,),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Icon(Icons.ve)
                          Text(
                            'Veg Club Sandwich Grilled',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: 10,
                          ),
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
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Rs.90',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10,),

                          Row(
                            children: [
                              Icon(Icons.favorite_border),
                              SizedBox(width: 10,),
                              Icon(Icons.shopping_cart),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(width: 70,),
                      Image.asset(
                        'images/image14.jpg',
                        height: 150,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 22,),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Icon(Icons.ve)
                          Text(
                            'Veg Club Sandwich Grilled',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: 10,
                          ),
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
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Rs.90',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10,),

                          Row(
                            children: [
                              Icon(Icons.favorite_border),
                              SizedBox(width: 10,),
                              Icon(Icons.shopping_cart),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(width: 70,),
                      Image.asset(
                        'images/image12.png',
                        height: 150,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 22,),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Icon(Icons.ve)
                          Text(
                            'Veg Club Sandwich Grilled',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: 10,
                          ),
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
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Rs.90',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10,),

                          Row(
                            children: [
                              Icon(Icons.favorite_border),
                              SizedBox(width: 10,),
                              Icon(Icons.shopping_cart),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(width: 70,),
                      Image.asset(
                        'images/image13.png',
                        height: 150,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                )



              ],
            ),
          ),
        ],
      ),
    );
  }
}
