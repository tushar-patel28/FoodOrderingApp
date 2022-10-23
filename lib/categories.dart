import 'package:flutter/material.dart';

import 'food_categories_model.dart';

class Categories extends StatelessWidget {
  List<FoodCategoriesModel> list = [];

  Categories({required this.list});

  //const Categories({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      childAspectRatio: 0.8,
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      shrinkWrap: false,
      primary: false,
      children: list
          .map(
            (e) => bottomContainer(
                image: e.image, price: e.price, name: e.name, onTap: () {}),
          )
          .toList(),
    );
  }

  bottomContainer(
      {required image,
      required price,
      required name,
      required Null Function() onTap}) {}
}
