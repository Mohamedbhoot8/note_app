import 'dart:io';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:notes/component/tetxformfield.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' as p;

class Addnote extends StatefulWidget {
  final String docid;
  const Addnote({super.key, required this.docid});

  @override
  State<Addnote> createState() => _AddnoteState();
}

GlobalKey<FormState> formstate = GlobalKey<FormState>();
TextEditingController note = TextEditingController();

class _AddnoteState extends State<Addnote> {
  File? file;
  String? url;
  bool get isSelected => url != null;

  Future<bool> requestPermission() async {
    var photoStatus = await Permission.photos.request();
    var cameraStatus = await Permission.camera.request();

    if (photoStatus.isDenied || cameraStatus.isDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Permission denied!")),
      );
      return false;
    }
    return true;
  }

  Future<void> pickImage(ImageSource source) async {
    bool hasPermission = await requestPermission();
    if (!hasPermission) return;

    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);

    if (image != null) {
      file = File(image.path);
      var imagename = p.basename(image.path);
      var refStorage = FirebaseStorage.instance.ref(imagename);
      await refStorage.putFile(file!);
      url = await refStorage.getDownloadURL();

      setState(() {});
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No image selected")),
      );
    }
  }

  void _showImageSourceActionSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Camera"),
              onTap: () {
                Navigator.pop(bottomSheetContext);
                pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Gallery"),
              onTap: () {
                Navigator.pop(bottomSheetContext);
                pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  addNote(BuildContext context, String docid) async {
    CollectionReference collectionNote = FirebaseFirestore.instance
        .collection('categorie')
        .doc(docid)
        .collection("note");

    if (formstate.currentState!.validate()) {
      try {
        await collectionNote.add({
          'note': note.text,
          "url": url ?? "none",
          "id": FirebaseAuth.instance.currentUser!.uid,
        });

        const snackBar = SnackBar(
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          content: AwesomeSnackbarContent(
            title: 'success',
            message: "Note added successfully",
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
            message: "Error adding the note",
            contentType: ContentType.failure,
          ),
        );

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(snackBar);
      }
    }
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
        title: const Text('AddNote'),
      ),
      body: Form(
          key: formstate,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                child: costomtextform(
                  hinttext: 'Enter Note',
                  mycontroler: note,
                  validator: (val) {
                    if (val == "") {
                      return "can not to be Empty.";
                    }
                    return null;
                  },
                ),
              ),
              MaterialButton(
                  color: isSelected == true ? Colors.green : Colors.red,
                  textColor: Colors.white,
                  height: 45,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50)),
                  onPressed: () {
                    _showImageSourceActionSheet();
                  },
                  child: const Text("Upload Image")),
              MaterialButton(
                  color: const Color.fromARGB(255, 81, 117, 146),
                  textColor: Colors.white,
                  height: 45,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50)),
                  onPressed: () {
                    addNote(context, widget.docid);
                  },
                  child: const Text("Add"))
            ],
          )),
    );
  }
}
