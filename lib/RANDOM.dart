import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class vansh extends StatefulWidget {
  const vansh({Key? key}) : super(key: key);

  @override
  State<vansh> createState() => _vanshState();
}

class _vanshState extends State<vansh> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Column(
        children: [
          Text('siya'),
          Text('qweerdf'),
        ],
      ),
        leading: Icon(Icons.arrow_back),
      ),
      body: Column(
        children: [
          Text('siya'),Text('siya'),Text('siya'),Text('siya',style: TextStyle(fontSize:30 ),),

        ],
      )

    );
    //return Container();
  }
}
