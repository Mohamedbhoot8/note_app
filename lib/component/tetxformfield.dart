// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';

class costomtextform extends StatelessWidget {
  final String hinttext;
  final String? Function(String?)? validator;
  final TextEditingController mycontroler;
  const costomtextform(
      {super.key,
      required this.hinttext,
      required this.mycontroler,
      required this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: mycontroler,
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50),
              borderSide:
                  const BorderSide(color: Color.fromARGB(255, 236, 232, 232))),
          filled: true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
          fillColor: Colors.grey[200],
          hintText: hinttext,
          hintStyle: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          )),
    );
  }
}
