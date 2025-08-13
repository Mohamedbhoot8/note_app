// ignore_for_file: avoid_print, unused_local_variable

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:notes/component/centerlogo.dart';
import 'package:notes/component/tetxformfield.dart';

// ignore: must_be_immutable
class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _LoginState();
}

GlobalKey<FormState> formState = GlobalKey();

class _LoginState extends State<Signup> {
  bool isloading = false;
  TextEditingController username = TextEditingController();

  TextEditingController email = TextEditingController();

  TextEditingController password = TextEditingController();

  @override
  void dispose() {
    super.dispose();

    username.dispose();
    email.dispose();
    password.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: isloading == true
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Container(
                padding: const EdgeInsets.all(20),
                child: ListView(
                  children: [
                    Form(
                      key: formState,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 100,
                          ),
                          const customlogoauth(),
                          const SizedBox(
                            height: 20,
                          ),
                          const Text(
                            "SignUp",
                            style: TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          const Text(
                            "SignUp to containe using the app",
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          const Text(
                            "User Name",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          costomtextform(
                            hinttext: "Enter Your username",
                            mycontroler: username,
                            validator: (val) {
                              if (val == "") {
                                return "لا يمكن ان يكون الحقل فارغ";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          const Text(
                            "Email",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          costomtextform(
                            hinttext: "Enter your Email",
                            mycontroler: email,
                            validator: (val) {
                              if (val == "") {
                                return "لا يمكن ان يكون الحقل فارغ";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            "Password",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          costomtextform(
                            hinttext: "Enter your password",
                            mycontroler: password,
                            validator: (val) {
                              if (val == "") {
                                return "لا يمكن ان يكون الحقل فارغ";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(
                            height: 50,
                          ),
                        ],
                      ),
                    ),
                    MaterialButton(
                      onPressed: () async {
                        if (formState.currentState!.validate()) {
                          try {
                            isloading = true;
                            setState(() {});
                            final credential = await FirebaseAuth.instance
                                .createUserWithEmailAndPassword(
                              email: email.text,
                              password: password.text,
                            );

                            FirebaseAuth.instance.currentUser!
                                .sendEmailVerification();
                            isloading = false;
                            setState(() {});
                            // ignore: use_build_context_synchronously
                            Navigator.of(context).pushReplacementNamed("Login");
                          } on FirebaseAuthException catch (e) {
                            isloading = false;
                            setState(() {});
                            if (e.code == 'weak-password') {
                              const snackBar = SnackBar(
                                elevation: 0,
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.transparent,
                                content: AwesomeSnackbarContent(
                                  title: 'warning!',
                                  message: 'The password provided is too weak.',
                                  contentType: ContentType.failure,
                                ),
                              );

                              // ignore: use_build_context_synchronously
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(snackBar);
                            } else if (e.code == 'email-already-in-use') {
                              const snackBar = SnackBar(
                                elevation: 0,
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.transparent,
                                content: AwesomeSnackbarContent(
                                  title: 'warning!',
                                  message:
                                      'The account already exists for that email..',
                                  contentType: ContentType.failure,
                                ),
                              );

                              // ignore: use_build_context_synchronously
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(snackBar);
                            }
                          } catch (e) {
                            isloading = false;
                            setState(() {});
                            print(e);
                          }
                        }
                      },
                      height: 45,
                      textColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50)),
                      color: Colors.blue,
                      child: const Text("Sign Up"),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamed("Login");
                      },
                      child: const Center(
                        child: Text.rich(TextSpan(children: [
                          TextSpan(text: "Have An Account?"),
                          TextSpan(
                              text: " Login",
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold))
                        ])),
                      ),
                    )
                  ],
                ),
              ));
  }
}
