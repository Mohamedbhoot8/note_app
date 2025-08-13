import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:notes/component/tetxformfield.dart';

class EditCategory extends StatefulWidget {
  final String docid;
  final String oldname;
  const EditCategory({super.key, required this.docid, required this.oldname});

  @override
  State<EditCategory> createState() => _EditCategoryState();
}

GlobalKey<FormState> formstate = GlobalKey<FormState>();
TextEditingController name = TextEditingController();

CollectionReference categories =
    FirebaseFirestore.instance.collection('categorie');
editCategory(BuildContext context, String docid) async {
  if (formstate.currentState!.validate()) {
    try {
      await categories.doc(docid).set({"full_name": name.text} , SetOptions(merge: true));

      const snackBar = SnackBar(
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        content: AwesomeSnackbarContent(
          title: 'Success',
          message: "Document edited successfully",
          contentType: ContentType.success,
        ),
      );

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(snackBar);

      await Future.delayed(const Duration(seconds: 1));

      Navigator.of(context).pop();
    } catch (e) {
      const snackBar = SnackBar(
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        content: AwesomeSnackbarContent(
          title: 'Error',
          message: "Error Editing the document",
          contentType: ContentType.failure,
        ),
      );
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(snackBar);
    }
  }
}

class _EditCategoryState extends State<EditCategory> {
  @override
  void initState() {
    super.initState();

    name.text = widget.oldname;
  }

  @override
  void dispose() {
    super.dispose();
    name.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( backgroundColor: Colors.grey[300],
          titleTextStyle: const TextStyle(
            color: Color.fromARGB(255, 81, 117, 146),
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: const IconThemeData(
            color: Color.fromARGB(255, 81, 117, 146),
            size: 30,
          ),
        title: const Text('Edit Category'),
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
                    editCategory(context, widget.docid);
                  },
                  child: const Text("Save"))
            ],
          )),
    );
  }
}
