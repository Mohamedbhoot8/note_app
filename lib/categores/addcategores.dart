import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:notes/component/tetxformfield.dart';

class AddCategory extends StatefulWidget {
  const AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

GlobalKey<FormState> formstate = GlobalKey<FormState>();
TextEditingController name = TextEditingController();

CollectionReference categories =
    FirebaseFirestore.instance.collection('categorie');

addCategory(BuildContext context) async {



  if (formstate.currentState!.validate()) {
    try {
      await categories.add({
        "id": FirebaseAuth.instance.currentUser!.uid,
        'full_name': name.text,
      });
      const snackBar = SnackBar(
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        content: AwesomeSnackbarContent(
          title: 'success',
          message: "Document added successfully",
          contentType: ContentType.success,
        ),
      );
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(snackBar);
      await Future.delayed(const Duration(seconds: 1));

      // ignore: use_build_context_synchronously
      Navigator.of(context)
          .pushNamedAndRemoveUntil('homepage', (route) => false);
    } catch (e) {
       
      const snackBar = SnackBar(
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        content: AwesomeSnackbarContent(
          title: 'Error',
          message: "Error adding the document",
          contentType: ContentType.success,
        ),
      );
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(snackBar);
    }
  }
}

class _AddCategoryState extends State<AddCategory> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        titleTextStyle: const TextStyle(
          color: Color.fromARGB(255, 81, 117, 146),
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 81, 117, 146),
          size: 30,
        ),
        title: const Text('AddCategory'),
      ),
      body: Form(
          key: formstate,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                child: costomtextform(
                  hinttext: 'Enter Name',
                  mycontroler: name,
                  validator: (val) {
                    if (val == "") {
                      return "can not to be Empty.";
                    }
                    return null;
                  },
                ),
              ),
              MaterialButton(
                  color: const Color.fromARGB(255, 81, 117, 146),
                  textColor: Colors.white,
                  height: 45,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50)),
                  onPressed: () {
                    addCategory(context);
                  },
                  child: const Text("Add"))
            ],
          )),
    );
  }
}
