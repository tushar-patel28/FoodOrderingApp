import 'package:flutter/material.dart';

class siyahostel extends StatefulWidget {
  const siyahostel({Key? key}) : super(key: key);

  @override
  State<siyahostel> createState() => _siyahostelState();
}

class _siyahostelState extends State<siyahostel> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Text('siya')
        ],
      ),
    );
  }
}
