import 'package:flutter/material.dart';

class project4 extends StatefulWidget {
  const project4({Key? key}) : super(key: key);

  @override
  State<project4> createState() => _project4State();
}

class _project4State extends State<project4> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20).copyWith(top: 50),
        children: [
          SizedBox(
            height: 20,
          ),
          Text(
            'Find your\nconsulation',
            style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey.shade300,
            ),
            child: Row(
              children: [
                Icon(Icons.search),
                SizedBox(
                  width: 10,
                ),
                Text('Search'),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Categories',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              customChip('Adults', true),
              customChip('Children', false),
              customChip('Men', false),
              customChip('Women', false),
            ],
          ),
          SizedBox(height: 20),
          Container(
            height: 260,
            child: ListView(
              physics: BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              children: [
                customContainer(Colors.orange, 'Cough & Cold', '10 Doctors'),
                customContainer(Colors.red, 'Cough & Cold', '10 Doctors'),
                customContainer(Colors.pink, 'Cough & Cold', '10 Doctors'),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Doctos',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.orange.shade100),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'images/image2.png',
                    fit: BoxFit.cover,
                    height: 70,
                    width: 70,
                  ),
                ),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dr stefini albert',style: TextStyle(fontSize: 25,color: Colors.orange),),
                    Text('Heart specialist'),
                  ],
                ),
                Spacer(),
                Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.orange),
                    child: Text(
                      'Call',
                      style: TextStyle(color: Colors.white),
                    )),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget customContainer(MaterialColor color, String title, String subTitle) {
    return Container(
      padding: EdgeInsets.all(15),
      margin: EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
          color: color.shade200, borderRadius: BorderRadius.circular(15)),
      height: 240,
      width: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 25, color: Colors.white),
          ),
          Text(
            subTitle,
            style: TextStyle(fontSize: 14, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget customChip(String title, bool active) {
    return Chip(
      label: Text(
        title,
        style: TextStyle(
          color: active ? Colors.orange.shade600 : Colors.grey[600],
        ),
      ),
      backgroundColor: active ? Colors.orange.shade200 : Colors.transparent,
    );
  }
}
