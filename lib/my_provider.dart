import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:siyaa/CartModel.dart';

import 'categories_model.dart';
import 'food_categories_model.dart';
import 'food_model.dart';

class Myprovider extends ChangeNotifier {
  List<CategoriesModel> burgerList = [];
  CategoriesModel? burgerModel;

  Future<void> getburgerCategory() async {
    List<CategoriesModel> newBurgerList = [];
    QuerySnapshot<Map<String, dynamic>> queryDocumentSnapshot =
        await FirebaseFirestore.instance
            .collection('categories')
            .doc('0D8sPXgogukGI2C2Gjhq')
            .collection('burger')
            .get();
    queryDocumentSnapshot.docs.forEach((element) {
      var burgerModel = CategoriesModel(
          image: element.data()['image'], name: element.data()['name']);
      // print('Element: ${burgerModel.name}');
      newBurgerList.add(burgerModel);
      burgerList = newBurgerList;
    });
    notifyListeners();
  }

  get throwBurgerList {
    return burgerList;
  }

  List<CartModel> cartList = [];
  List<CartModel> newCartList = [];

  late CartModel cartModel;

  void addToCart(
      {required String image,
      required String name,
      required int price,
      required int quantity}) {
    cartModel =
        CartModel(image: image, name: name, price: price, quantity: quantity);
    newCartList.add(cartModel);
    cartList = newCartList;
  }

  get throwburgerList {
    return cartList;
  }

  //2nd catergory
  //sandwich
  List<CategoriesModel> SandwichList = [];
  CategoriesModel? SandwichModel;

  Future<void> getSandwichCategory() async {
    List<CategoriesModel> newSandwichList = [];
    QuerySnapshot<Map<String, dynamic>> queryDocumentSnapshot =
        await FirebaseFirestore.instance
            .collection('categories')
            .doc('0D8sPXgogukGI2C2Gjhq')
            .collection('Sandwich')
            .get();
    queryDocumentSnapshot.docs.forEach((element) {
      var SandwichModel = CategoriesModel(
          image: element.data()['image'], name: element.data()['name']);
      // print('Element: ${SandwichModel.name}');
      newSandwichList.add(SandwichModel);
      SandwichList = newSandwichList;
    });
    notifyListeners();
  }

  get throwSandwichList {
    return SandwichList;
  }

  // 3rd category
  List<CategoriesModel> pizzaList = [];
  CategoriesModel? pizzaModel;

  Future<void> getPizzaCategory() async {
    List<CategoriesModel> newPizzaList = [];
    QuerySnapshot<Map<String, dynamic>> queryDocumentSnapshot =
        await FirebaseFirestore.instance
            .collection('categories')
            .doc('0D8sPXgogukGI2C2Gjhq')
            .collection('Pizza')
            .get();
    queryDocumentSnapshot.docs.forEach((element) {
      var pizzaModel = CategoriesModel(
          image: element.data()['image'], name: element.data()['name']);
      // print('Element: ${pizzaModel.name}');
      newPizzaList.add(pizzaModel);
      pizzaList = newPizzaList;
    });
    notifyListeners();
  }

  get throwPizzaList {
    return pizzaList;
  }

  // 4th catergory
  List<CategoriesModel> puffList = [];
  CategoriesModel? puffModel;

  Future<void> getPuffCategory() async {
    List<CategoriesModel> newPuffList = [];
    QuerySnapshot<Map<String, dynamic>> queryDocumentSnapshot =
        await FirebaseFirestore.instance
            .collection('categories')
            .doc('0D8sPXgogukGI2C2Gjhq')
            .collection('Puff')
            .get();
    queryDocumentSnapshot.docs.forEach((element) {
      var puffModel = CategoriesModel(
          image: element.data()['image'], name: element.data()['name']);
      // print('Element: ${puffModel.name}');
      newPuffList.add(puffModel);
      puffList = newPuffList;
    });
    notifyListeners();
  }

  get throwPuffList {
    return puffList;
  }

  // Single food item
  List<FoodModel> foodModelList = [];
  late FoodModel foodModel;

  Future<void> getFoodList() async {
    List<FoodModel> newFoodModelList = [];

    QuerySnapshot<Map<String, dynamic>> queryDocumentSnapshot =
        await FirebaseFirestore.instance.collection('Foods').get();
    queryDocumentSnapshot.docs.forEach((element) {
      foodModel = FoodModel(
          image: element.data()['image'],
          name: element.data()['name'],
          price: element.data()['price']);
      // print(foodModel.name);
      newFoodModelList.add(foodModel);
    });
    foodModelList = newFoodModelList;
    notifyListeners();
  }

  get throwFoodModelList {
    return foodModelList;
  }

  //burger Categories list
  List<FoodCategoriesModel> burgerCategoriesList = [];
  late FoodCategoriesModel burgerCategoriesModel;

  Future<void> getBurgerCategoriesList() async {
    List<FoodCategoriesModel> newBurgerCategoriesList = [];
    QuerySnapshot<Map<String, dynamic>> queryDocumentSnapshot =
        await FirebaseFirestore.instance
            .collection('foodcategories')
            .doc('3OClwtLQxCwRzLdm7v6N')
            .collection('burger')
            .get();
    queryDocumentSnapshot.docs.forEach((element) {
      burgerCategoriesModel = FoodCategoriesModel(
          name: element.data()['name'],
          image: element.data()['image'],
          price: element.data()['price']);
      newBurgerCategoriesList.add(burgerCategoriesModel);
    });
    burgerCategoriesList = newBurgerCategoriesList;
    // print(burgerCategoriesModel.name);
  }

  get throwBurgerCategoriesList {
    return burgerCategoriesList;
  }

  //sandwich category list
  List<FoodCategoriesModel> sandwichCategoriesList = [];
  late FoodCategoriesModel sandwichCategoriesModel;

  Future<void> getsandwichCategoriesList() async {
    List<FoodCategoriesModel> newsandwichCategoriesList = [];
    QuerySnapshot<Map<String, dynamic>> queryDocumentSnapshot =
    await FirebaseFirestore.instance
        .collection('foodcategories')
        .doc('3OClwtLQxCwRzLdm7v6N')
        .collection('Sandwich')
        .get();
    queryDocumentSnapshot.docs.forEach((element) {
      sandwichCategoriesModel = FoodCategoriesModel(
          name: element.data()['name'],
          image: element.data()['image'],
          price: element.data()['price']);
      newsandwichCategoriesList.add(sandwichCategoriesModel);
    });
    sandwichCategoriesList = newsandwichCategoriesList;
     //print(sandwichCategoriesModel.name);
  }

  get throwSandwichCategoriesList {
    return sandwichCategoriesList;
  }

  // Pizza category list
  List<FoodCategoriesModel> pizzaCategoriesList = [];
  late FoodCategoriesModel pizzaCategoriesModel;

  Future<void> getPizzaCategoriesList() async {
    List<FoodCategoriesModel> newPizzaCategoriesList = [];
    QuerySnapshot<Map<String, dynamic>> queryDocumentSnapshot =
    await FirebaseFirestore.instance
        .collection('foodcategories')
        .doc('3OClwtLQxCwRzLdm7v6N')
        .collection('Pizza')
        .get();
    queryDocumentSnapshot.docs.forEach((element) {
      pizzaCategoriesModel = FoodCategoriesModel(
          name: element.data()['name'],
          image: element.data()['image'],
          price: element.data()['price']);
      newPizzaCategoriesList.add(pizzaCategoriesModel);
    });
    pizzaCategoriesList = newPizzaCategoriesList;
   // print(pizzaCategoriesModel.name);
  }

  get throwPizzaCategoriesList {
    return pizzaCategoriesList;
  }


  //puff category
  List<FoodCategoriesModel> puffCategoriesList = [];
  late FoodCategoriesModel puffCategoriesModel;

  Future<void> getPuffCategoriesList() async {
    List<FoodCategoriesModel> newPuffCategoriesList = [];
    QuerySnapshot<Map<String, dynamic>> queryDocumentSnapshot =
    await FirebaseFirestore.instance
        .collection('foodcategories')
        .doc('3OClwtLQxCwRzLdm7v6N')
        .collection('Puff')
        .get();
    queryDocumentSnapshot.docs.forEach((element) {
      puffCategoriesModel = FoodCategoriesModel(
          name: element.data()['name'],
          image: element.data()['image'],
          price: element.data()['price']);
      newPuffCategoriesList.add(puffCategoriesModel);
    });
    puffCategoriesList = newPuffCategoriesList;
    // print(pizzaCategoriesModel.name);
  }

  get throwPuffCategoriesList {
    return puffCategoriesList;
  }



  /*List<CartModel> CartList = [];
  List<CartModel> newcartList = [];
  late CartModel cartModel;
  void addToCart({
    required String image,
    required String name,
    required int price,
    required int quantity,
  }) {
    cartModel = CartModel(
      image: image,
      name: name,
      price: price,
      quantity: quantity,
    );
    newCartList.add(cartModel);
    cartList = newCartList;
  }

  get throwCartList {
    return cartList;
  }
*/


  //add to cart
/*List<CartModel> CartList= [];
  List<CartModel> cartList= [];
   late CartModel cartModel;
  void addToCart({required String image,required String name, required int price,required int quantity}){
    cartModel = CartModel(image: image, name: name, price: price, quantity: quantity);
  }
  get throwCartList{
    return cartList;
  }*/







/*List<CartModel> cartList = [];
  List<CartModel> newCartList = [];

  late CartModel cartModel;

  void addToCart(
      {required String image,
        required String name,
        required int price,
        required int quantity}) {
    cartModel =
        CartModel(image: image, name: name, price: price, quantity: quantity);
    newCartList.add(cartModel);
    cartList = newCartList;
  }

  get throwCartList {
    return cartList;
  }*/
}
