import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class demoui1 extends StatefulWidget {
  const demoui1({Key? key}) : super(key: key);

  @override
  State<demoui1> createState() => _demoui1State();
}

class _demoui1State extends State<demoui1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.grey.shade900,
          leading: Icon(Icons.arrow_back),
          actions: [
            Icon(Icons.phone),
            SizedBox(width: 30),
            (Icon(Icons.video_call))
          ],
          title: //Icon(Icons.person),
              Text('Sebastian Rudiger'),
        ),
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          Sendercard(),
          Receivercard(),
          Sendercard(),
          Receivercard(),Sendercard(),
          Receivercard(),Sendercard(),
          Receivercard(),
          /*Chip(
            backgroundColor: Colors.grey.shade200,
            label: Text('Hi,Jimmy Any Update Today'),
          ),
          Chip(backgroundColor: Colors.grey.shade300, label: Text('11:00 am')),
          SizedBox(width: 150),
          Row(
            children: [
              Spacer(),
              Chip(
                backgroundColor: Colors.grey.shade300,
                label: Text('All good we have some update'),
              ),
            ],
          ),
        ],
      ),*/
        ]));
  }

  Widget Sendercard() {
    return Row(
      children: [
        Spacer(),
        Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: BoxDecoration(
                  color: Color(0xff6e3ffe),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
  Widget Receivercard(){
    return Row(
      children: [
        Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
