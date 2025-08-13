// ignore_for_file: file_names

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:notes/all/aboutus.dart';
import 'package:notes/all/contactus.dart';
import 'package:notes/categores/editcategores.dart';
import 'package:notes/note/viewnote.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List items = [
    {
      "nameofpage": "Home",
      "iconofpage": Icons.home,
      "action": "home",
    },
    {
      "nameofpage": "Contact Us",
      "iconofpage": Icons.phone,
      "action": "contact",
    },
    {
      "nameofpage": "About us",
      "iconofpage": Icons.question_mark,
      "action": "about",
    },
  ];

  bool isloading = true;
  List<QueryDocumentSnapshot> data = [];
  getdata() async {
    
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("categorie")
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
        endDrawer: Drawer(
          child: Container(
            color: const Color(0xFF2C5A71),
            child: Column(
              children: [
                const UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                  ),
                  currentAccountPicture: CircleAvatar(
                    backgroundImage: AssetImage('images/me.jpg'),
                  ),
                  accountName: Text("Mohamed"),
                  accountEmail: Text("mohamedbhoot@gmail.com"),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.pop(context); 

                              Future.delayed(Duration.zero, () async {
                                final action = items[index]["action"];

                                if (action == "home") {
                                  return; 
                                } else if (action == "contact") {
                                  Navigator.push(
                                      // ignore: use_build_context_synchronously
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const ContactUsPage()));
                                } else if (action == "about") {
                                  Navigator.push(
                                      // ignore: use_build_context_synchronously
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => const AboutUsPage()));
                                }
                              });
                            },
                            child: ListTile(
                              title: Text(
                                items[index]["nameofpage"],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              leading: Icon(
                                items[index]["iconofpage"],
                                size: 40,
                                color: const Color.fromARGB(255, 107, 171, 223),
                              ),
                            ),
                          ),
                          const Divider(
                              color: Colors.white24, indent: 20, endIndent: 20),
                        ],
                      );
                    },
                  ),
                ),
                const Divider(color: Colors.white24, indent: 20, endIndent: 20),
                Container(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        onPressed: () async {
                          isloading = true;
                          setState(() {});
                          await FirebaseAuth.instance.signOut();
                          await Future.delayed(const Duration(seconds: 1));
                          isloading = false;
                          setState(() {});
                          // ignore: use_build_context_synchronously
                          Navigator.of(context).pushNamedAndRemoveUntil(
                              'Login', (route) => false);
                        },
                        iconSize: 50,
                        color: const Color.fromARGB(255, 107, 171, 223),
                        icon: const Icon(Icons.logout),
                      ),
                 
                      InkWell(
                        onTap: () async {
                          isloading = true;
                          setState(() {});
                          await FirebaseAuth.instance.signOut();
                          await Future.delayed(const Duration(seconds: 1));
                          isloading = false;
                          setState(() {});
                          // ignore: use_build_context_synchronously
                          // ignore: use_build_context_synchronously
                          Navigator.of(context).pushNamedAndRemoveUntil(
                              'Login', (route) => false);
                        },
                        child: const Text(
                          "Sign Out",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
            backgroundColor: const Color.fromARGB(255, 81, 117, 146),
            child: const Icon(color: Colors.white, Icons.add),
            onPressed: () {
              Navigator.of(context).pushNamed('addcategory');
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
          title: const Text("Home page"),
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
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  Viewnote(categoryid: data[index].id)));
                    },
                    onLongPress: () {
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.question,
                        animType: AnimType.rightSlide,
                        title: 'choice',
                        desc: 'Choose what you want',
                        btnCancelText: "Delete",
                        btnOkText: "Edit",
                        btnCancelOnPress: () async {
                          await FirebaseFirestore.instance
                              .collection('categorie')
                              .doc(data[index].id)
                              .delete();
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
                        btnOkOnPress: () async {
                
                          await Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => EditCategory(
                                docid: data[index].id,
                                oldname: data[index]["full_name"],
                              ),
                            ),
                          );

                          getdata(); 
                        },
                      ).show();
                    },
                    child: Card(
                        child: Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Image.asset(
                            "images/OIP.jpeg",
                            height: 100,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            data[index]["full_name"],
                            style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold),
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
