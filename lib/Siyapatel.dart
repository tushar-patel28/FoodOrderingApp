import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
      title: Row(
        children: [
          Icon(Icons.arrow_back),
          SizedBox(width: 20),
          Text('Home'),
          SizedBox(width: 20),
          Text('app'),
        ],
      ),
    ));
  }
}
