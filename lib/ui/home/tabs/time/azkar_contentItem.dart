import 'package:flutter/material.dart';

class AzkarContentItem extends StatelessWidget {
  final String zekr;
  final String count;

  const AzkarContentItem({super.key, required this.zekr, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.grey.shade200,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            zekr,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 10),
          Text("عدد التكرار: $count", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
