// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:umshare/loader.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  Loader loader = Loader();
  bool isVisible = false;
  bool isHovered = false;
  bool isHovered2 = false;

  Widget logInMethod() => Padding(
    padding: EdgeInsetsGeometry.all(8.0),
    child: ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color.fromARGB(255, 255, 218, 30),
        minimumSize: const Size.fromHeight(55),
      ),
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return Dialog(
                backgroundColor: Colors.transparent,
                child: loader.loaderz(),
              );
            },
          );
        }
      },
      label: Text("Log In", style: TextStyle(color: Colors.black)),
      icon: Icon(FontAwesomeIcons.doorOpen, color: Colors.black),
    ),
  );

  Widget formInput() => Column(
    children: [
      Align(
        alignment: AlignmentGeometry.topLeft,
        child: Text(
          "Username or Email",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ),
      SizedBox(height: 8.0),
      TextFormField(
        decoration: const InputDecoration(
          filled: true,
          fillColor: Colors.white,
          icon: Icon(Icons.person),
          suffixText: "@umindanao.edu.ph",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (String? value) {
          if (value == null || value.isEmpty) {
            return "Please enter some text";
          }
          return null;
        },
      ),
      SizedBox(height: 10.0),
      Align(
        alignment: AlignmentGeometry.topLeft,
        child: Text(
          "Password",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
      SizedBox(height: 8.0),
      TextFormField(
        obscureText: isVisible,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          icon: Icon(Icons.lock),
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                isVisible = !isVisible;
              });
            },
            icon: Icon((isVisible ? Icons.visibility : Icons.visibility_off)),
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (String? value) {
          if (value == null || value.isEmpty) {
            return "Please enter some text";
          }
          return null;
        },
      ),
      SizedBox(height: 10.0),
      MouseRegion(
        onEnter: (event) {
          setState(() {
            isHovered = true;
          });
        },
        onExit: (event) {
          setState(() {
            isHovered = false;
          });
        },
        child: GestureDetector(
          onTap: () {
            setState(() {
              isVisible = !isVisible;
            });
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Forgot password?",
                style: TextStyle(
                  fontSize: 13,
                  color: isHovered ? Colors.blue : null,
                  decorationColor: isHovered ? Colors.blue : null,
                  decoration: isHovered ? TextDecoration.underline : null,
                ),
              ),
            ],
          ),
        ),
      ),
      SizedBox(height: 8.0),
      Text("OR"),
      SizedBox(height: 10.0),
      ElevatedButton.icon(
        onPressed: () {},
        style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
        icon: Image.asset("imgs/google.png", width: 150, height: 50),
        label: Align(
          alignment: AlignmentGeometry.topLeft,
          child: Text(
            "Log in with Google",
            style: TextStyle(color: Colors.black, fontSize: 13),
          ),
        ),
      ),
      SizedBox(height: 15.0),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Don't have account?", style: TextStyle(fontSize: 13)),
          SizedBox(width: 8.0),
          MouseRegion(
            onEnter: (event) {
              setState(() {
                isHovered2 = true;
              });
            },
            onExit: (event) {
              setState(() {
                isHovered2 = false;
              });
            },
            child: GestureDetector(
              onTap: () {},
              child: Text(
                "Sign up?",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: isHovered2 ? Colors.blue : null,
                  decorationColor: isHovered2 ? Colors.blue : null,
                  decoration: isHovered2 ? TextDecoration.underline : null,
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );

  Widget umLogo() => Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Image.asset("imgs/Logo.png", height: 85, width: 85),
      SizedBox(height: 20.0),
      Text("UMShare", style: TextStyle(fontFamily: 'Kavoon', fontSize: 29)),
      SizedBox(height: 5.0),
      Text(
        "Share what you have, ",
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
      SizedBox(height: 0.5),

      Text(
        "find what you need.",
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: FaIcon(FontAwesomeIcons.arrowLeft),
        ),
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 25),
          child: Column(
            children: <Widget>[
              umLogo(),
              SizedBox(height: 25.0),
              Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(1, 237, 237, 237).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    vertical: 30,
                    horizontal: 31,
                  ),
                  child: formInput(),
                ),
              ),
              SizedBox(height: 5.0),
              logInMethod(),
            ],
          ),
        ),
      ),
    );
  }
}
