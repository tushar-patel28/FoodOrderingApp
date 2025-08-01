import 'package:flutter/material.dart';
class googlepay extends StatefulWidget {
  const googlepay({Key? key}) : super(key: key);

  @override
  State<googlepay> createState() => _googlepayState();
}

class _googlepayState extends State<googlepay> {
  @override
  Widget build(BuildContext context) {
    //return Container();
    return Scaffold(
      appBar: AppBar(title: Text('Payment Selection')),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          const SizedBox(height: 10,),


        ],
      ),

    );
  }
}
