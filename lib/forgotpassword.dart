import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practiceforbackend/signin.dart';

class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _ForgotpasswordState();
}

class _ForgotpasswordState extends State<Forgotpassword> {
  @override
  TextEditingController emailcontroller = TextEditingController();
  final FirebaseAuth Auth = FirebaseAuth.instance;

  void forgotpassword() async {
    final email = emailcontroller.text.toString().trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("enter email"),
          backgroundColor: Colors.green,
          showCloseIcon: true,
          closeIconColor: Colors.red,
        ),
      );
      return;
    }
      try {
        await Auth.sendPasswordResetEmail(email: email);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("verification email sent"),
            backgroundColor: Colors.green,
            showCloseIcon: true,
          ),
        );

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => signin(),));
        
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed:${(e).toString()}"),
            backgroundColor: Colors.red,
            showCloseIcon: true,
          ),
        );
      }
  }

  @override
  void dispose() {
    emailcontroller.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text("Enter your Email"),
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                hintText: "email",
                prefix: Icon(Icons.mail),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                forgotpassword();
              },
              child: Text("Forget Password"),
            ),
          ],
        ),
      ),
    );
  }
}
