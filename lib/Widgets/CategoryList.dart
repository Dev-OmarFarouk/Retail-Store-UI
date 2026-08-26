import 'package:flutter/material.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key, required this.cateColor, required this.cateImage, required this.cateText});

  final int cateColor;
  final String cateImage;
  final String cateText;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Color(cateColor),
          radius: 50,
          child: Image.asset(cateImage),
        ),
        SizedBox(height: 17),
        Text(cateText, style: TextStyle(color: Color(0xff6D3805), fontSize: 15),)
      ],
    );
  }
}
