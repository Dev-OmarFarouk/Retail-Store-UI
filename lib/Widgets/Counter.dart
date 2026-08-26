import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}
   int counter = 1;
class _CounterState extends State<Counter> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                if (counter > 0) {
                  counter--;
                }
              });
            },
            child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 12,
            child:  Icon(Icons.remove, size: 16, color: Color(0xFF4A1500))),
          ),
          SizedBox(width: 16),
          Text(
            "$counter",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4A1500),
            ),
          ),
          SizedBox(width: 16),
          GestureDetector(
            onTap: () {
              setState(() {
                counter++;
              });
            },
            child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 12,
            child: Icon(Icons.add, size: 16, color: Color(0xFF4A1500))),
          )

        ],
      ),
    );
  }
}
