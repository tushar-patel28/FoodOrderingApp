import 'package:flutter/material.dart';

import 'bottom_Cointainer.dart';
import 'detail_page.dart';
import 'food_categories_model.dart';

class Categories extends StatelessWidget {
  List<FoodCategoriesModel> list = [];

  Categories({required this.list});

  //const Categories({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black,
      body: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        shrinkWrap: false,
        primary: false,
        children: list
            .map(
              (e) => BottomContainer(
                  image: e.image,
                  price: e.price,
                  name: e.name,
                  onTap: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => DetailPage(
                          image: e.image,
                          name: e.name,
                          price: e.price,
                        ),
                      ),
                    );
                  }),
            )
            .toList(),
      ),
    );
  }

  bottomContainer(
      {required image,
      required price,
      required name,
      required Null Function() onTap}) {}
}
