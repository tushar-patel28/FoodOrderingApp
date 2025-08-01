import 'package:flutter/material.dart';
class demosiya extends StatefulWidget {
  const demosiya({Key? key}) : super(key: key);

  @override
  State<demosiya> createState() => _demosiyaState();
}

class _demosiyaState extends State<demosiya> {
  @override
  Widget build(BuildContext context) {
    //return Container();
    return Scaffold(
      body: Row(
        children: [
          Text('siya')
        ],
      ),
    );
  }
}
