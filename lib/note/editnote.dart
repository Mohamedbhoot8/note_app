import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:notes/component/tetxformfield.dart';

class EditNote extends StatefulWidget {
  final String notedocid;
   final String categoryid;
  final String oldname;
  const EditNote({super.key, required this.notedocid, required this.oldname, required this.categoryid});

  @override
  State<EditNote> createState() => _EditNoteState();
}

GlobalKey<FormState> formstate = GlobalKey<FormState>();
TextEditingController name = TextEditingController();

class _EditNoteState extends State<EditNote> {
  editCategory(BuildContext context, String notedocid) async {
    CollectionReference collectionNote = FirebaseFirestore.instance
        .collection('categorie')
        .doc(widget.categoryid)
        .collection("note");
    if (formstate.currentState!.validate()) {
      try {
        await collectionNote.doc(notedocid).update({'note': name.text});

        const snackBar = SnackBar(
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          content: AwesomeSnackbarContent(
            title: 'Success',
            message: "Note edited successfully",
            contentType: ContentType.success,
          ),
        );

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(snackBar);

        await Future.delayed(const Duration(seconds: 1));

        Navigator.pop(context);
      } catch (e) {
        const snackBar = SnackBar(
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          content: AwesomeSnackbarContent(
            title: 'Error',
            message: "Error Editing the Note",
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

  @override
  void initState() {
    super.initState();

    name.text = widget.oldname;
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
        title: const Text('Edit Note'),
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
                    editCategory(context, widget.notedocid);
                  },
                  child: const Text("Save"))
            ],
          )),
    );
  }
}
