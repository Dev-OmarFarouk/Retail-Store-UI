import 'package:flutter/material.dart';
import 'package:iti/Widgets/CartList.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final List<String> cartTitle = [
    "Red Apple",
    "Original Banana",
    "Avocado Bowl",
    "Salmon"
  ];
  final List<String> cartNum = ["2", "2", "1", "2"];
  final List<String> cartImage = [
    "assets/images/apple.png",
    "assets/images/banana.png",
    "assets/images/avocado.png",
    "assets/images/salamon.png"
  ];
  final List<String> cartPrice = [r"$4.99", r"$5.99", r"$24", r"$50"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cart",
          style: TextStyle(
            color: Color(0xffFF5E00),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Expanded allows the ListView to take all remaining vertical space
            Expanded(
              child: ListView.builder(
                itemCount: cartTitle.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.all(12.0),
                    child: CartList(
                      cartTitle: cartTitle[index],
                      cartImage: cartImage[index],
                      cartPrice: cartPrice[index],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding:  EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor:  Color(0xffFF5E00),
                  fixedSize:  Size.fromHeight(50),
                  side:  BorderSide(color: Color(0xffFF5E00)),
                ),
                child:  Text(
                  "Check Out",
                  style: TextStyle(
                    color: Color(0xffFFFFFF),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}