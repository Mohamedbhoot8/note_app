import 'package:flutter/material.dart';

// ignore: camel_case_types
class custombutton extends StatelessWidget {
  final String buttonname;
  final void Function()? onpressed;

  const custombutton({super.key, required this.buttonname, this.onpressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 45,
      textColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      color: Colors.blue,
      onPressed: () {},
      child: Text(buttonname),
    );
  }
}
// ignore: camel_case_types
class custombuttonupload extends StatelessWidget {
  final String buttonname;
  final void Function()? onpressed;
  final bool isselected;

  const custombuttonupload(
      {super.key,
      required this.buttonname,
      this.onpressed,
      required this.isselected});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 45,
      textColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      color: isselected ? Colors.green : Colors.red,
      onPressed: () {},
      child: Text(buttonname),
    );
  }
}
