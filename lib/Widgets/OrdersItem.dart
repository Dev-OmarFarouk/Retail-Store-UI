import 'package:flutter/material.dart';

class OrdersItem extends StatelessWidget {
  const OrdersItem({super.key, required this.price, required this.orderNumber, required this.orderStatus, required this.orderDate});
  final String price;
  final String orderNumber;
  final String orderStatus;
  final String orderDate;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      trailing: Text(price, style: TextStyle(
        color: Color(0xffFF5E00),
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),),
      leading: CircleAvatar(
        backgroundColor: Color(0xFFF37A20),
        child: Icon(Icons.shopping_basket_outlined, color: Color(0xffFFFFFF),),
      ),
      title: Text("Order $orderNumber", style: TextStyle(
        color: Color(0xff804F1E),
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(orderStatus, style: TextStyle(
            fontWeight: FontWeight.w400,
      fontSize: 14,
    ),),
          Text(orderDate, style: TextStyle(
            color: Color(0xff804F1E),
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),)
        ],
      ),
      
    );
  }
}
