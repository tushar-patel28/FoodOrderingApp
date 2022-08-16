import 'package:flutter/material.dart';
import 'package:siyaa/profile.dart';

class ui extends StatefulWidget {
  const ui({Key? key}) : super(key: key);

  @override
  State<ui> createState() => _uiState();
}

class _uiState extends State<ui> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Chatroon',
          style: TextStyle(color: Colors.black),
        ),
        leading: Icon(Icons.arrow_back,color: Colors.black,),
        actions: [
          GestureDetector(
            onTap: () {

                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (context) => profile1()));
              } ,

              child: Icon(Icons.supervised_user_circle,color: Colors.black,)),
        ],
        backgroundColor: Colors.grey.shade600,
      ),
      body: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              //height: 50,
              // width: 40,
              //margin: EdgeInsets.all(50),

              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(color: Colors.grey.shade300),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //Icon(Icons.account_circle),
                  Chip(
                    backgroundColor: Colors.blue.shade200,
                    label: Text(
                      'S',
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Siya patel',
                        style:
                            TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Icon(Icons.check),
                          SizedBox(width: 8),
                          Text('Perfect! will check it'),
                          Icon(Icons.local_fire_department)
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          //SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),

            child: Container(
              //height: 50,
              // width: 40,
              //
              decoration: BoxDecoration(color: Colors.grey.shade300),

              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              //decoration: BoxDecoration(color: Colors.grey),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //Icon(Icons.account_circle),
                  Chip(
                    backgroundColor: Colors.orange.shade200,
                    label: Text(
                      'T',
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tirth patel',
                        style:
                            TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Icon(Icons.check),
                          SizedBox(width: 8),
                          Text('Perfect! will check it'),
                          Icon(Icons.local_fire_department)
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              //height: 50,
              // width: 40,
              //margin: EdgeInsets.all(50),
              decoration: BoxDecoration(color: Colors.grey.shade300),

              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              //decoration: BoxDecoration(color: Colors.grey),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //Icon(Icons.account_circle),
                  Chip(
                    backgroundColor: Colors.pink.shade200,
                    label: Text(
                      'U',
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Usha patel',
                        style:
                            TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Icon(Icons.check),
                          SizedBox(width: 8),
                          Text('Perfect! will check it'),
                          Icon(Icons.local_fire_department)
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              //height: 50,
              // width: 40,
              //margin: EdgeInsets.all(50),
              decoration: BoxDecoration(color: Colors.grey.shade300),

              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              //decoration: BoxDecoration(color: Colors.grey),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //Icon(Icons.account_circle),
                  Chip(
                    backgroundColor: Colors.purple.shade200,
                    label: Text(
                      'H',
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hasmukh patel',
                        style:
                            TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Icon(Icons.check),
                          SizedBox(width: 8),
                          Text('Perfect! will check it'),
                          Icon(Icons.local_fire_department)
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              //height: 50,
              // width: 40,
              //margin: EdgeInsets.all(50),
              decoration: BoxDecoration(color: Colors.grey.shade300),

              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              //decoration: BoxDecoration(color: Colors.grey),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //Icon(Icons.account_circle),
                  Chip(
                    backgroundColor: Colors.green.shade200,
                    label: Text(
                      'V',
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Vani patel',
                        style:
                            TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Icon(Icons.check),
                          SizedBox(width: 8),
                          Text('Perfect! will check it'),
                          Icon(Icons.local_fire_department)
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              //height: 50,
              // width: 40,
              //margin: EdgeInsets.all(50),
              decoration: BoxDecoration(color: Colors.grey.shade300),

              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              //decoration: BoxDecoration(color: Colors.grey),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //Icon(Icons.account_circle),
                  Chip(
                    backgroundColor: Colors.blue.shade200,
                    label: Text(
                      'S',
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Smit patel',
                        style:
                        TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Icon(Icons.check),
                          SizedBox(width: 8),
                          Text('Perfect! will check it'),
                          Icon(Icons.local_fire_department)
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              //height: 50,
              // width: 40,
              //margin: EdgeInsets.all(50),
              decoration: BoxDecoration(color: Colors.grey.shade300),

              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              //decoration: BoxDecoration(color: Colors.grey),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //Icon(Icons.account_circle),
                  Chip(
                    backgroundColor: Colors.orange.shade200,
                    label: Text('s',
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Smit patel',
                        style:
                        TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Icon(Icons.check),
                          SizedBox(width: 8),
                          Text('Perfect! will check it'),
                          Icon(Icons.local_fire_department)
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
