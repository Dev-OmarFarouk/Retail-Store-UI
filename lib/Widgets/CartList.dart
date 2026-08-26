import 'package:flutter/material.dart';
import 'package:iti/Widgets/Counter.dart';

class CartList extends StatelessWidget {
  const CartList({super.key, required this.cartTitle, required this.cartImage, required this.cartPrice});
  final String cartTitle;
  final String cartImage;
  final String cartPrice;
  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        color: Color(0xffA42B32),
        child: Icon(Icons.delete, color: Color(0xffFFFFFF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Image.asset(
                cartImage,
                height: 70,
                width: 70,
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cartTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A1500),
                    ),
                  ),
                  SizedBox(height: 8),
                  Counter(),
                ],
              ),

              Spacer(),
              Text(cartPrice, style: TextStyle(color: Color(0xff6D3805), fontSize: 18, fontWeight: FontWeight.w400)),
              Text(" kg", style: TextStyle(color: Color(0xff6D3805), fontSize: 12))

            ],
          ),
          Divider(
            thickness: 1,
            color: Color(0xFFE5E5E5),
          ),
           ],
      ),
    );
  }
}
