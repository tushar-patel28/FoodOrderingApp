import 'package:flutter/material.dart';

class smit extends StatefulWidget {
  const smit({Key? key}) : super(key: key);

  @override
  State<smit> createState() => _smitState();
}

class _smitState extends State<smit> {
  @override
  Widget build(BuildContext context) {
    //return Container();
    return Scaffold(
      body: Container(
        margin: EdgeInsets.all(60),
       // padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Smit Patel aka BB',style:TextStyle(fontWeight: FontWeight.bold,fontSize: 35),),
            SizedBox(height: 5,),
            Text('Cricket: Bowling Allrounder(off Spiner',style:TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 5,),
            Text('Status: Single',style:TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 5,),
            Text('Age:16',style:TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 5,),
            Text('Dob:10/11/2005',style:TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            //Text(''),

          ],
        ),
      ),
    );
  }
}
