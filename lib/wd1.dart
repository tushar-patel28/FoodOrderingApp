import 'package:flutter/material.dart';
class wk1 extends StatefulWidget {
  const wk1({Key? key}) : super(key: key);

  @override
  State<wk1> createState() => _wk1State();
}

class _wk1State extends State<wk1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: Icon(Icons.arrow_back),backgroundColor: Colors.white,),
      body: Container(


        child: Column(

          children: [
            Row(

              children: [
                //SizedBox(height: 130,),
                Text('Partners',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                SizedBox(width: 140,),
                Text('Ecoworld',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.blue
                ),),
                SizedBox(width: 10,),
                Icon(Icons.location_on,color: Colors.blue,),

              ],
            ),
            SizedBox(height: 30,),
            Container( padding: EdgeInsets.all(15),
              margin: EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.grey.shade300,

              ),

              child: Row(children: [
                Icon(Icons.search),
                SizedBox(width: 30,),
                Text('Search Partners',style: TextStyle(fontSize: 18,color: Colors.grey),),
              ],),
            ),
            Container(
              decoration: BoxDecoration(color: Colors.grey.shade300),
            )
          ],
        ),
      ),
    );
    //return Container();
  }
}
