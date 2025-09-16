import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practiceforbackend/forgotpassword.dart';
import 'package:practiceforbackend/home.dart';
import 'package:practiceforbackend/signUP.dart';

class signin extends StatefulWidget {
  const signin({super.key});

  @override
  State<signin> createState() => _signinState();
}

class _signinState extends State<signin> {
  @override
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final FirebaseAuth Auth = FirebaseAuth.instance;
  void signin() async{
    try {
     await Auth.signInWithEmailAndPassword(
        email: emailcontroller.text.toString().trim(),
        password: passwordcontroller.text.toString(),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Sign in Successfull"),
          backgroundColor: Colors.green,
          showCloseIcon: false,
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Homepage()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed ${e.toString()}"),
          backgroundColor: Colors.red,
          showCloseIcon: true,
        ),
      );
    }
  }
  @override
  void dispose() {
    // TODO: implement dispose
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SignIn"), centerTitle: true),
      body: Column(
        children: [
          TextFormField(
            controller: emailcontroller,
            decoration: InputDecoration(
              hintText: 'email',
              prefix: Icon(Icons.mail),
            ),
          ),
          SizedBox(height: 20),
          TextFormField(
            controller: passwordcontroller,
            decoration: InputDecoration(
              hintText: "Password",
              prefix: Icon(Icons.lock),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(onPressed: () {
            signin();
          }, child: Text("Sign in")),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => siignup()),
              );
            },
            child: Text(
              "Sign Up",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: (){}, child: Text("Sign in with google")
          ),
          SizedBox(height: 20,),
          TextButton(onPressed: (){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Forgotpassword(),));}, child: Text("Forgot Password"))
        ],
      ),
    );
  }
}
