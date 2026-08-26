import 'package:flutter/material.dart';
import 'package:iti/Widgets/CategoryList.dart';

class CategoriesScreen extends StatelessWidget {
   CategoriesScreen({super.key});

   List<int> cateColor = [0xffEDD0FF, 0xffFFD9BA, 0xffFACCCC, 0xffFBC1BD, 0xffFFE299, 0xffD3E5C4, 0xffDAF2FC, 0xffFFDEF6, 0xffFECA97];
   List<String> cateImage = [
     "assets/images/grape.png",
     "assets/images/pumpkin.png",
     "assets/images/meat.png",
     "assets/images/fish.png",
     "assets/images/shrimp.png",
     "assets/images/pumpkin.png",
     "assets/images/juice.png",
     "assets/images/egg.png",
     "assets/images/icecream.png",
     "assets/images/cake.png"
   ];
   List<String> cateText = ["Fruits", "Vegetables", "Meat", "Fish", "Sea Food", "Juice", "Egg & Milk", "Ice Cream", "Cake"];


   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Categories", style: TextStyle(color: Color(0xffFF5E00), fontSize: 20, fontWeight: FontWeight.bold)),
        bottom: PreferredSize(preferredSize: Size.fromHeight(50),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: TextStyle(color: Color(0xffAC8E71)),
                  filled: true,
                  fillColor: Color(0xffF3F3F3),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Color(0xffF3F3F3))
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Color(0xffFF5E00))
                  ),
                ),
              ),
            ),),
      ),
      body: GridView.builder(
          itemCount: cateColor.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
          itemBuilder: (context, index) {
            return CategoryList(
                cateColor: cateColor[index],
                cateImage: cateImage[index],
                cateText: cateText[index]);
          },),
    );
  }
}
