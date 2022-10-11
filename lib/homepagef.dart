import 'package:flutter/material.dart';

class homepagef extends StatefulWidget {
  const homepagef({Key? key}) : super(key: key);

  @override
  State<homepagef> createState() => _homepagefState();
}

class _homepagefState extends State<homepagef> {
  @override
  Widget build(BuildContext context) {
    // return Container();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0.0,
        leading: Icon(Icons.arrow_back),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.red,
              backgroundImage: AssetImage('images/image12.png'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
                hintText: "Search Food",
                hintStyle: TextStyle(color: Colors.black),
                prefixIcon: Icon(Icons.search),
                fillColor: Color(0xff3a3e3e),
                border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10))),
          ),
          Column(
            children: [],
          ),
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
                image: DecorationImage(
              image: AssetImage('images/image12.png'),
            ),
            color: Colors.grey,borderRadius: BorderRadius.circular(10)),
          )
        ],
      ),
    );
  }
}
