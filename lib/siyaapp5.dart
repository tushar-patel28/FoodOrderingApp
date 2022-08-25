import 'package:flutter/material.dart';

class siyaapp5 extends StatefulWidget {
  const siyaapp5({Key? key}) : super(key: key);

  @override
  State<siyaapp5> createState() => _siyaapp5State();
}

class _siyaapp5State extends State<siyaapp5> {
  @override
  Widget build(BuildContext context) {
    //return Container(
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
                          'Puff',
                          style: TextStyle(fontSize: 22),
                        ),
                        SizedBox(
                          width: 270,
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
                            Row(
                              children: [
                                Text(
                                  'Jeera Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 190,),
                                Text(
                                  'Rs. 15',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),

                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Sev Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 210,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Sev Peanut Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 150,),
                                Text(
                                  'Rs 30',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                           /* Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.star, color: Colors.green[500]),
                                Icon(Icons.star, color: Colors.green[500]),
                                Icon(Icons.star, color: Colors.green[500]),
                                Icon(Icons.star, color: Colors.green[500]),
                                const Icon(Icons.star, color: Colors.black),
                              ],
                            ),*/
                           /* SizedBox(
                              height: 10,
                            ),
                            Text(
                              'Rs.80',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 10,),*/

                           /* Row(
                              children: [
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),*/
                          ],
                        ),
                        /*SizedBox(width: 130,),
                        Image.asset(
                          'images/image12.png',
                          height: 150,
                          width: 100,
                          fit: BoxFit.cover,
                        ),*/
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
                              'GARLIC PUFF',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w800),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Garlic Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 190,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Garlic Sev Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 155,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Garlic Peanut Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 130,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            /*Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.star, color: Colors.green[500]),
                                Icon(Icons.star, color: Colors.green[500]),
                                Icon(Icons.star, color: Colors.green[500]),
                                Icon(Icons.star, color: Colors.green[500]),
                                const Icon(Icons.star, color: Colors.black),
                              ],
                            ),*/
                            /*SizedBox(
                              height: 10,
                            ),
                            Text(
                              'Rs.100',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 10,),*/

                           /* Row(
                              children: [
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),*/
                          ],
                        ),
                        //SizedBox(width: 60,),
                        /*Image.asset(
                          'images/image13.png',
                          height: 150,
                          width: 100,
                          fit: BoxFit.cover,
                        ),*/
                      ],
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20)),

                    child: Expanded(
                      child: Row(

                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  'SCHEZWAN PUFF',
                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.w800),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Schezwan Jeera Puff',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 105,),
                                    Text(
                                      'Rs. 20',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 18,),
                                    Icon(Icons.favorite_border),
                                    SizedBox(width: 10,),
                                    Icon(Icons.shopping_cart),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      ' Schezwan Sev Puff',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 115,),
                                    Text(
                                      'Rs. 20',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 18,),
                                    Icon(Icons.favorite_border),
                                    SizedBox(width: 10,),
                                    Icon(Icons.shopping_cart),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Schezwan Onion Puff',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 100,),
                                    Text(
                                      'Rs. 20',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 18,),
                                    Icon(Icons.favorite_border),
                                    SizedBox(width: 10,),
                                    Icon(Icons.shopping_cart),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Schezwan Paneer Puff',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 90,),
                                    Text(
                                      'Rs. 20',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 18,),
                                    Icon(Icons.favorite_border),
                                    SizedBox(width: 10,),
                                    Icon(Icons.shopping_cart),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Salad Puff',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 190,),
                                    Text(
                                      'Rs. 20',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 18,),
                                    Icon(Icons.favorite_border),
                                    SizedBox(width: 10,),
                                    Icon(Icons.shopping_cart),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Salad Cheese Puff',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 125,),
                                    Text(
                                      'Rs. 20',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 18,),
                                    Icon(Icons.favorite_border),
                                    SizedBox(width: 10,),
                                    Icon(Icons.shopping_cart),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Salad Malai Puff',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 140,),
                                    Text(
                                      'Rs. 20',

                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 18,),
                                    Icon(Icons.favorite_border),
                                    SizedBox(width: 10,),
                                    Icon(Icons.shopping_cart),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SizedBox(
                                  height: 10,
                                ),

                                /*Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.star, color: Colors.green[500]),
                                    Icon(Icons.star, color: Colors.green[500]),
                                    Icon(Icons.star, color: Colors.green[500]),
                                    Icon(Icons.star, color: Colors.green[500]),
                                    const Icon(Icons.star, color: Colors.black),
                                  ],
                                ),*/
                                /*SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'Rs.100',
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
                                ),*/

                              ],
                            ),
                          ),
                          /*SizedBox(width: 120,),
                          Image.asset(
                            'images/img.png',
                            height: 150,
                            width: 100,
                            fit: BoxFit.cover,
                          ),*/

                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20)),

                    child: Row(

                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'YOGI SP. PUFF',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w800),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Cheese Chilly puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 120,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Garlic Chilly Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 130,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Tandoori Sp. Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 125,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Mayo Sp. Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 150,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Pizza Sp. Puff ',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 140,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Panner Chilly Sp. Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 85,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Peri-Peri Sp. Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 125,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),

                            SizedBox(
                              height: 10,
                            ),
                            /*Row(
                              children: [
                                Text(
                                  'Schezwan Jeera Puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 95,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),*/
                            SizedBox(
                              height: 10,
                            ),
                            /*Text(
                              'Veg Sandwich Grilled',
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
                              'Rs.80',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 10,),*/
                            /*Row(
                              children: [
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),*/

                          ],
                        ),
                       // SizedBox(width: 130,),
                        /*Image.asset(
                          'images/image13.png',
                          height: 150,
                          width: 100,
                          fit: BoxFit.cover,
                        ),*/

                      ],
                    ),
                  ),
                  // SizedBox(height: 20,),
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
                            Text(
                              'CHINESE PUFF',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w800),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Chinese puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 160,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Chinese Cheese puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 95,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Chinese cheese chilly',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 90,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Chinese Schzewan puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 70,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Chinese garlic puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 110,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Chinese peri-peri puff',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 80,),
                                Text(
                                  'Rs. 20',

                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 18,),
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),

                          ],


                        ),


                        /*Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //Icon(Icons.ve)
                            /*Text(
                              'Veg  Cheese Sandwich Grilled',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),*/
                           // SizedBox(
                            //  height: 10,
                            ),*/
                           /* Row(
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
                            ),*/
                           // SizedBox(height: 10,),

                           /* Row(
                              children: [
                                Icon(Icons.favorite_border),
                                SizedBox(width: 10,),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(width: 60,),
                        Image.asset(
                          'images/image13.png',
                          height: 150,
                          width: 100,
                          fit: BoxFit.cover,
                        ),*/
                      ],
                    ),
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
                     // Text('CHEESE PUFF'),
                      Text(
                        'CHEESE PUFF',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w800),
                      ),

                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            'Cheese puff',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 160,),
                          Text(
                            'Rs. 20',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 18,),
                          Icon(Icons.favorite_border),
                          SizedBox(width: 10,),
                          Icon(Icons.shopping_cart),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            'Cheese Onion puff',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 110,),
                          Text(
                            'Rs. 20',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 18,),
                          Icon(Icons.favorite_border),
                          SizedBox(width: 10,),
                          Icon(Icons.shopping_cart),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),

                      Row(
                        children: [
                          Text(
                            'Cheese Schzewan puff',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 90,),
                          Text(
                            'Rs. 20',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 18,),
                          Icon(Icons.favorite_border),
                          SizedBox(width: 10,),
                          Icon(Icons.shopping_cart),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            'Cheese Tikki puff',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 110,),
                          Text(
                            'Rs. 20',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 18,),
                          Icon(Icons.favorite_border),
                          SizedBox(width: 10,),
                          Icon(Icons.shopping_cart),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            'Chinese puff',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 160,),
                          Text(
                            'Rs. 20',

                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 18,),
                          Icon(Icons.favorite_border),
                          SizedBox(width: 10,),
                          Icon(Icons.shopping_cart),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),

                    ],
                  )
                ],
              ),
            )
          ],
        ),

    );
    //);
  }
}
