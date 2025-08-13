// ignore_for_file: file_names

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:notes/note/addnote.dart';
import 'package:notes/note/editnote.dart';

class Viewnote extends StatefulWidget {
  final String categoryid;
  const Viewnote({super.key, required this.categoryid});

  @override
  State<Viewnote> createState() => _HomepageState();
}

class _HomepageState extends State<Viewnote> {
  bool isloading = true;

  List<QueryDocumentSnapshot> data = [];
  getdata() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("categorie")
        .doc(widget.categoryid)
        .collection("note")
        .where("id", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .get();

    data.clear();

    data.addAll(querySnapshot.docs);

    isloading = false;

    setState(() {});
  }

  @override
  void initState() {
    getdata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        floatingActionButton: FloatingActionButton(
            backgroundColor: const Color.fromARGB(255, 81, 117, 146),
            child: const Icon(color: Colors.white, Icons.add),
            onPressed: () async {
              await Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => Addnote(
                        docid: widget.categoryid,
                      )));
              getdata();
            }),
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
          title: const Text("Note"),
          leading: IconButton(
              onPressed: () {
                // ignore: use_build_context_synchronously
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_rounded)),
        ),
        body: isloading == true
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : GridView.builder(
                itemCount: data.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, mainAxisExtent: 173),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => EditNote(
                            notedocid: data[index].id,
                            oldname: data[index]["note"],
                            categoryid: widget.categoryid,
                          ),
                        ),
                      );

                      getdata();
                    },
                    onLongPress: () {
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.warning,
                        animType: AnimType.rightSlide,
                        title: 'Warning...',
                        desc: 'Are you sure you want to delete this note?',
                        btnCancelOnPress: () {},
                        btnOkOnPress: () async {
                          await FirebaseFirestore.instance
                              .collection('categorie')
                              .doc(widget.categoryid)
                              .collection("note")
                              .doc(data[index].id)
                              .delete();

                          if (data[index]["url"] != null &&
                              data[index]["url"] != "none" &&
                              data[index]["url"]
                                  .toString()
                                  .startsWith("https://")) {
                            await FirebaseStorage.instance
                                .refFromURL(data[index]["url"])
                                .delete();
                          }
                          setState(() {
                            data.removeAt(index);
                          });

                          const snackBar = SnackBar(
                            elevation: 0,
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.transparent,
                            content: AwesomeSnackbarContent(
                              title: 'success',
                              message: "Deleted successfully",
                              contentType: ContentType.success,
                            ),
                          );
                          // ignore: use_build_context_synchronously
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(snackBar);
                        },
                      ).show();
                    },
                    child: Card(
                        child: Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            data[index]["note"],
                            style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.network(
                              data[index]["url"],
                              width: double.infinity,
                              height: 100,
                              fit: BoxFit.cover,
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                    child: Icon(Icons.broken_image));
                              },
                            ),
                          )
                        ],
                      ),
                    )),
                  );
                },
              ),
      ),
    );
  }
}
