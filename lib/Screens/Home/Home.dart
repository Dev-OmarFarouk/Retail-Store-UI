import 'package:flutter/material.dart';
import 'package:iti/Widgets/CategoryList.dart';
import 'package:iti/Widgets/DealsList.dart';

class Home extends StatelessWidget {
  //Categories Lists
  Home({super.key});
  List<int> cateColor = [0xffEDD0FF, 0xffFFD9BA, 0xffFACCCC, 0xffFBC1BD];
  List<String> cateImage = [
    "assets/images/grape.png",
    "assets/images/pumpkin.png",
    "assets/images/meat.png",
    "assets/images/fish.png",
  ];
  List<String> cateText = ["Fruits", "Vegetables", "Meat", "Fish"];

  //Deals Lists
  List<String> dealsImage = [
    "assets/images/apple.png",
    "assets/images/banana.png",
    "assets/images/banana2.png"
  ];
  List<String> dealsTitle = ["Red Apple", "Fresh Banana", "Banana"];
  List<String> dealsPrice = [r"$4.99", r"$5.99", r"$4.99"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            SizedBox(height: 49),
            Image.asset("assets/images/HomeBanner.png", height: 139),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Categories",
                  style: TextStyle(
                    color: Color(0xff6D3805),
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                Text(
                  textAlign: TextAlign.right,
                  "See All",
                  style: TextStyle(
                    color: Color(0xffFF5E00),
                    fontWeight: FontWeight.w400,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            SizedBox(
              height: 172,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: cateImage.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CategoryList(
                      cateColor: cateColor[index],
                      cateImage: cateImage[index],
                      cateText: cateText[index],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 42),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Popular Deals",
                  style: TextStyle(
                    color: Color(0xff6D3805),
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                Text(
                  textAlign: TextAlign.right,
                  "See All",
                  style: TextStyle(
                    color: Color(0xffFF5E00),
                    fontWeight: FontWeight.w400,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            SizedBox(height: 33),
            SizedBox(
              height: 250,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dealsImage.length,
                  itemBuilder: (context, index) {
                    return DealsList(
                        dealsImage: dealsImage[index],
                        dealsTitle: dealsTitle[index],
                        dealsPrice: dealsPrice[index]);
                  },),
            )
          ],
        ),
      ),
    );
  }
}
