import 'package:flutter/material.dart';

class homepagef extends StatefulWidget {
  const homepagef({Key? key}) : super(key: key);

  @override
  State<homepagef> createState() => _homepagefState();
}

class _homepagefState extends State<homepagef> {
  Widget drawer({required String name,required IconData icon}){
    return Row(
      children: [
        ListTile(
          leading: Icon(icon,color: Colors.white,),


          trailing: Text(name,style: TextStyle(fontSize: 20,color: Colors.white),),
        ),
      ],
    );
  }
  Widget bottomContainer(
      {required String image, required int price, required String name}) {
    return Container(
      height: 270,
      width: 220,
      decoration: BoxDecoration(
          color: Colors.black, borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage(image),
          ),
          ListTile(
            leading: Text(
              name,
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            trailing: Text(
              '₹ $price',
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.star,
                  size: 20,
                  color: Colors.green,
                ),
                Icon(
                  Icons.star,
                  size: 20,
                  color: Colors.green,
                ),
                Icon(
                  Icons.star,
                  size: 20,
                  color: Colors.green,
                ),
                Icon(
                  Icons.star,
                  size: 20,
                  color: Colors.green,
                ),
                Icon(
                  Icons.star,
                  size: 20,
                  color: Colors.green,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget categoriesContainer({required String image, required String name}) {
    return Column(
      children: [
        GestureDetector(
          // onTap: onTap,
          child: Container(
            margin: EdgeInsets.only(left: 20),
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(image)),
              color: Colors.grey,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          name,
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // return Container();
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: Colors.black,
          child: SafeArea(
            child: Column(
              children: [
                UserAccountsDrawerHeader(
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage('images/image1.png'))),
                    currentAccountPicture: CircleAvatar(backgroundImage: AssetImage('images/image12.png')),
                    accountName: Text('siya'),
                    accountEmail: Text('cbscb@hmail')),
                drawer(name: 'profile', icon:Icons.person ),
                drawer(name: 'cart', icon:Icons.shopping_cart ),
                drawer(name: 'order', icon:Icons.person ),
                Text('Communicate',style: TextStyle(color: Colors.white,fontSize: 20),),
                drawer(name: 'change', icon: Icons.lock),
                drawer(name:'logout', icon: Icons.exit_to_app),


              ],
            ),
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0.0,
        // leading: Icon(Icons.arrow_back),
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
      body: Container(
        // margin: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                decoration: InputDecoration(
                    hintText: "Search Food",
                    hintStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(Icons.search),
                    fillColor: Color(0xff3a3e3e),
                    border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10))),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  categoriesContainer(image: 'images/image12.png', name: 'All'),
                  categoriesContainer(image: 'images/image12.png', name: 'All'),
                  categoriesContainer(image: 'images/image12.png', name: 'All'),
                  categoriesContainer(image: 'images/image12.png', name: 'All'),
                  categoriesContainer(image: 'images/image12.png', name: 'All'),
                  categoriesContainer(image: 'images/image12.png', name: 'All'),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              height: 510,
              child: GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                shrinkWrap: false,
                primary: false,
                children: [
                  bottomContainer(
                      image: 'images/image12.png', price: 60, name: 'burger'),
                  bottomContainer(
                      image: 'images/image12.png', price: 60, name: 'burger'),
                  bottomContainer(
                      image: 'images/image12.png', price: 60, name: 'burger'),
                  bottomContainer(
                      image: 'images/image12.png', price: 60, name: 'burger'),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
