import 'package:flutter/material.dart';
import 'package:iti/Widgets/OrdersItem.dart';

class OrdersScreen extends StatelessWidget {
  OrdersScreen({super.key});
  List<String> price = [r"$700", r"$452", r"$281"];
  List<String> orderNumber = ["#345", "#346", "347"];
  List<String> orderStatus = ["Delivered", "Cancelled", "Delivered"];
  List<String> orderDate = ["October 26, 2014", "October 14, 2016", "October 14, 2016"];



  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Orders', style: TextStyle(color: Color(0xffFF5E00), fontSize: 24, fontWeight: FontWeight.bold)),
          centerTitle: true,
          bottom: const TabBar(
            unselectedLabelColor: Color(0xff6D3805),
            labelColor: Color(0xffFF5E00),
            indicatorColor: Color(0xffFF5E00),
            tabs: <Widget>[
              Tab(text: "Ongoing"),
              Tab(text: "History"),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            Center(child: Text("No Items")),
            ListView.separated(
                separatorBuilder: (context, index) => Divider(),
                itemCount: price.length,
              itemBuilder: (context, index) {
                return OrdersItem(
                    price: price[index],
                    orderNumber: orderNumber[index],
                    orderStatus: orderStatus[index],
                    orderDate: orderDate[index]);
              },
            )
          ],
        ),
      ),
    );
  }
}
