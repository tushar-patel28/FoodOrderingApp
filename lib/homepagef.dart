//library dart.js;

//import 'dart:js';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:siyaa/categories.dart';
import 'package:siyaa/categories_model.dart';
import 'package:siyaa/detail_page.dart';
import 'package:siyaa/food_categories_model.dart';
import 'package:siyaa/my_provider.dart';
//import 'package:path/path.dart';

import 'CartPage.dart';
import 'bottom_Cointainer.dart';
import 'food_model.dart';

class homepagef extends StatefulWidget {
  const homepagef({Key? key}) : super(key: key);

  @override
  State<homepagef> createState() => _homepagefState();
}

class _homepagefState extends State<homepagef> {
  //1st
  List<CategoriesModel> burgerList = [];

  //2nd
  List<CategoriesModel> SandwichList = [];

  //3rd
  List<CategoriesModel> pizzaList = [];

  //4th
  List<CategoriesModel> puffList = [];

  //
  List<FoodModel> singleFoodList = [];

  //
  List<FoodCategoriesModel> burgerCategoriesList = [];

  //
  List<FoodCategoriesModel> sandwichCategoriesList = [];

  //
  List<FoodCategoriesModel> pizzaCategoriesList = [];

  //
  List<FoodCategoriesModel> puffCategoriesList = [];

  Widget drawer(
      {required String name, required IconData icon, VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(
        icon,
        color: Colors.white,
      ),
      trailing: Text(
        name,
        style: TextStyle(fontSize: 20, color: Colors.white),
      ),
    );
  }

  Widget categoriesContainer(
      {required String image,
      required String name,
      required VoidCallback onTap}) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            margin: EdgeInsets.only(left: 20),
            height: 65,
            width: 80,
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage(image)),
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

//1st
  Widget burger() {
    return Row(
      children: burgerList
          .map((e) => categoriesContainer(
              image: e.image,
              name: e.name,
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Categories(
                        list: burgerCategoriesList,
                      ),
                    ));
              }))
          .toList(),
    );
  }

  //2nd
  Widget Sandwich() {
    return Row(
      children: SandwichList.map((e) => categoriesContainer(
          image: e.image,
          name: e.name,
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Categories(
                    list: sandwichCategoriesList,
                  ),
                ));
          })).toList(),
    );
  }

  //3rd
  Widget pizza() {
    return Row(
      children: pizzaList
          .map((e) => categoriesContainer(
              image: e.image,
              name: e.name,
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Categories(
                        list: pizzaCategoriesList,
                      ),
                    ));
              }))
          .toList(),
    );
  }

  //4th
  Widget puff() {
    return Row(
      children: puffList
          .map((e) => categoriesContainer(
              image: e.image,
              name: e.name,
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Categories(
                        list: puffCategoriesList,
                      ),
                    ));
              }))
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    Myprovider provider = Provider.of<Myprovider>(context);
    //1st
    provider.getburgerCategory();
    burgerList = provider.throwBurgerList;
    //2nd
    provider.getSandwichCategory();
    SandwichList = provider.throwSandwichList;
    //3rd
    provider.getPizzaCategory();
    pizzaList = provider.throwPizzaList;
    //4th
    provider.getPuffCategory();
    puffList = provider.throwPuffList;
    // single food list

    provider.getFoodList();
    singleFoodList = provider.throwFoodModelList;
    // burger category list
    provider.getBurgerCategoriesList();
    burgerCategoriesList = provider.throwBurgerCategoriesList;
    //sandwich
    provider.getsandwichCategoriesList();
    sandwichCategoriesList = provider.throwSandwichCategoriesList;
    //pizza
    provider.getPizzaCategoriesList();
    pizzaCategoriesList = provider.throwPizzaCategoriesList;
    //puff
    provider.getPuffCategoriesList();
    puffCategoriesList = provider.throwPuffCategoriesList;

    // return Container();
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: Colors.black,
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                UserAccountsDrawerHeader(
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage('images/image16.png'))),
                    currentAccountPicture: CircleAvatar(
                        backgroundImage: AssetImage('images/image22.png')),
                    accountName: Text('siya'),
                    accountEmail: Text('siya@gmail.com')),
                drawer(name: 'profile', icon: Icons.person),
                drawer(
                    name: 'cart',
                    icon: Icons.shopping_cart,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => CartPage()));
                    }),
                drawer(name: 'order', icon: Icons.person),
                Divider(
                  thickness: 2,
                  color: Colors.white,
                ),
                ListTile(
                  leading: Text(
                    'Communicate',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
                // Text('Communicate',style: TextStyle(color: Colors.white,fontSize: 20),),
                drawer(name: 'change', icon: Icons.lock),
                drawer(name: 'logout', icon: Icons.exit_to_app),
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
              backgroundImage: AssetImage('images/image22.png'),
            ),
          ),
        ],
      ),
      body: Container(
        color: Colors.black,
        // margin: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                decoration: InputDecoration(
                    hintText: "Search Food",
                    hintStyle: TextStyle(color: Colors.white),
                    prefixIcon: Icon(Icons.search),
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10))),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  burger(),
                  Sandwich(),
                  pizza(),
                  puff(),
                  /*categoriesContainer(
                      image: 'images/image17.png', name: 'pizza'),
                  categoriesContainer(
                      image: 'images/image21.png', name: 'burger'),
                  categoriesContainer(
                      image: 'images/image12.png', name: 'sandwich'),
                  categoriesContainer(image: 'images/image17.png', name: 'All'),
                  categoriesContainer(image: 'images/image21.png', name: 'All'),
                  categoriesContainer(image: 'images/image12.png', name: 'All'),*/
                ],
              ),
            ),
            SafeArea(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                height: 510,
                child: GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  shrinkWrap: false,
                  primary: false,
                  children: singleFoodList
                      .map(
                        (e) => BottomContainer(
                            image: e.image,
                            price: e.price,
                            name: e.name,
                            onTap: () {
                              Navigator.of(context)
                                  .pushReplacement(MaterialPageRoute(
                                      builder: (context) => DetailPage(
                                            image: e.image,
                                            name: e.name,
                                            price: e.price,
                                          )));
                            }),
                      )
                      .toList(),
                  // children: [
                  /*bottomContainer(
                      image: 'images/image17.png',
                      price: 90,
                      name: 'pizza',
                      onTap: () => addToCart(name: 'pizza', price: 90),
                    ),
                    bottomContainer(
                      image: 'images/image12.png',
                      price: 70,
                      name: 'sandwich',
                      onTap: () => addToCart(name: 'sandwich', price: 70),
                    ),
                    bottomContainer(
                      image: 'images/image21.png',
                      price: 60,
                      name: 'burger',
                      onTap: () => addToCart(name: 'burger', price: 60),
                    ),
                    bottomContainer(
                      image: 'images/image15.png',
                      price: 100,
                      name: 'Grill sandwich',
                      onTap: () => addToCart(name: 'Grill sandwich', price: 100),
                    ),*/
                  // ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  void addToCart({String? name, int? price}) {
    FirebaseFirestore db = FirebaseFirestore.instance;
    db
        .collection('cartData')
        .doc('user1')
        .collection('order')
        .get()
        .then((value) {
      if (value.docs.any((element) => element.id == '$name')) {
        value.docs.forEach((element) {
          if (element.id == '$name') {
            element.data().update('qty', (value) => value + 1);
          }
        });
      } else {}
    });
  }

  void OnTap() {}
}
