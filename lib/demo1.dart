import 'package:flutter/material.dart';

class demo1 extends StatefulWidget {
  const demo1({Key? key}) : super(key: key);

  @override
  State<demo1> createState() => _demo1State();
}

class _demo1State extends State<demo1> {
  @override
  Widget build(BuildContext context) {
    //return Container();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'demo page',
          style: TextStyle(color: Colors.white),
        ),
        leading: Icon(Icons.arrow_back),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(40),
          height: 150,
          width: 270,
          decoration: BoxDecoration(
              color: Colors.grey, borderRadius: BorderRadius.circular(250)),
          child: Text(
            'this is for demo',
            style: TextStyle(fontSize: 30, color: Colors.black),
          ),
        ),
      ),
    );
  }
}
