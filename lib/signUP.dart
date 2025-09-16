import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practiceforbackend/signin.dart';

class siignup extends StatefulWidget {
  const siignup({super.key});

  @override
  State<siignup> createState() => _siignupState();
}

class _siignupState extends State<siignup> {
  @override
  final formKey = GlobalKey<FormState>();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final FirebaseAuth Auth = FirebaseAuth.instance;
  void register() async{
    try {
      await Auth.createUserWithEmailAndPassword(
        email: emailcontroller.text.toString().trim(),
        password: passwordcontroller.text.toString(),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Registeration Successfull"),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
          showCloseIcon: true,
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => signin()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Registeration Failed ${e.toString()}"),
          backgroundColor: Colors.red,
          showCloseIcon: true,
        ),
      );
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    namecontroller.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SignUp"), centerTitle: true),
      body: Form(
        key: formKey,
        child: Column(

          children: [
            TextFormField(
              controller: namecontroller,
              decoration: InputDecoration(
                hintText: "name",
                prefix: Icon(Icons.person),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                hintText: "email",
                prefix: Icon(Icons.mail),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: passwordcontroller,
              decoration: InputDecoration(
                hintText: "Password",
                prefix: Icon(Icons.password),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "value is not null";
                } else if (value.length < 8) {
                  return "value will be 8 charchter";
                } else if (!RegExp(r'[A-Z]').hasMatch(value)) {
                  return ' value will have one capital alphabet';
                } else if (!RegExp(r'[0-9]').hasMatch(value)) {
                  return "value will habe one number";
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  register();
                }
              },
              child: Text("SignUp", style: TextStyle(color: Colors.brown)),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => signin()),
                );
              },
              child: Text("Login!"),
            ),
          ],
        ),
      ),
    );
  }
}
