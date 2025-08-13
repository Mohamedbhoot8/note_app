import 'package:flutter/material.dart';

// ignore: camel_case_types
class customlogoauth extends StatelessWidget {
  const customlogoauth({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        alignment: Alignment.center,
        width: 100,
        height: 100,
        decoration: BoxDecoration(
            color: Colors.grey[100], borderRadius: BorderRadius.circular(200)),
        child: Image.asset(
          "images/note.jpg",
          height: 100,
          width: 100,
        ),
      ),
    );
  }
}
