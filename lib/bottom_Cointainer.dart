import 'package:flutter/material.dart';
class BottomContainer extends StatelessWidget {
  final  String image;
  final String name;
  final int price;
  final VoidCallback onTap;

  BottomContainer({required this.image, required this.price, required this.name,  required this.onTap,});
 // const BottomContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        /*height: 270,
          width: 220,*/
        decoration: BoxDecoration(
            color: Colors.grey.shade900, borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(image),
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
      ),
    );
  }
}
