import 'package:flutter/material.dart';

class CustomContainerDetails extends StatelessWidget {
  final String? titletext;
  final String? datatext;

  final IconData? icon;
  const CustomContainerDetails({
    super.key,
    required this.titletext,
    required this.icon,
    required this.datatext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 175,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              children: [
                Icon(icon, color: const Color.fromARGB(221, 8, 108, 249)),
                SizedBox(width: 10),
                Text(
                  titletext!,
                  style: TextStyle(
                    color: const Color.fromARGB(221, 90, 90, 90),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              '$datatext',
              style: TextStyle(
                fontSize: 25,
                color: const Color.fromARGB(221, 0, 0, 0),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
