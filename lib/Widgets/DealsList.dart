import 'package:flutter/material.dart';

class DealsList extends StatelessWidget {
  const DealsList({super.key, required this.dealsImage, required this.dealsTitle, required this.dealsPrice});

  final String dealsImage;
  final String dealsTitle;
  final String dealsPrice;

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 185,
      width: 150,
      margin: EdgeInsets.symmetric(horizontal: 12),
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          color: Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(20)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Image.asset(dealsImage, alignment: AlignmentGeometry.center)),
          Text(dealsTitle, style: TextStyle(color: Color(0xff6D3805), fontSize: 15, fontWeight: FontWeight.bold)),
          SizedBox(height: 2),
          Text("1kg, price", style: TextStyle(color: Color(0xff929292), fontSize: 12, fontWeight: FontWeight.w400)),
          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(dealsPrice, style: TextStyle(color: Color(0xffFF5E00), fontSize: 20, fontWeight: FontWeight.bold)),
              CircleAvatar(backgroundColor: Color(0xff3AA14C),child: Icon(Icons.add, color: Color(0xffFFFFFF),))
            ],
          )
        ],
      ),
    );
  }
}
