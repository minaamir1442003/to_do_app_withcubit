
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Head extends StatefulWidget {
  const Head({super.key});

  @override
  State<Head> createState() => _HeadState();
}

class _HeadState extends State<Head> {
    late String formattedDate;

  @override
  void initState() {
    super.initState();
    DateTime now = DateTime.now();
    int day = now.day;
    int month = now.month;
    int year = now.year;
    formattedDate = '$day / $month / $year';
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                "Today",
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
      
              ),
              Text(formattedDate,
               style: TextStyle(fontSize: 18, color: Colors.grey),)
            ],
          ),
          Icon(Icons.date_range,size: 30,)
        ],
      ),
    );
  }
}