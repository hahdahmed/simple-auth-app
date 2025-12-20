// ignore_for_file: deprecated_member_use, sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Stack(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 20),

                    Text(
                      "SIGNUP",
                      style: TextStyle(
                        fontSize: 35,
                        fontFamily: "myfont",
                        color: Colors.grey[800],
                      ),
                    ),

                    SizedBox(height: 20),

                    SvgPicture.asset("assets/icons/signup.svg", height: 220),

                    SizedBox(height: 25),
                    /////////////////////////// email
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.purple[100],
                        borderRadius: BorderRadius.circular(66),
                      ),
                      width: 266,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        decoration: InputDecoration(
                          icon: Icon(Icons.person, color: Colors.purple[800]),
                          hintText: "your email :",
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    ////////////////// password
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.purple[100],
                        borderRadius: BorderRadius.circular(66),
                      ),
                      width: 266,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        decoration: InputDecoration(
                          icon: Icon(Icons.lock, color: Colors.purple[800]),
                          hintText: "password :",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    ////////////////////// elevation buttom
                    ElevatedButton(
                      onPressed: () {},
                      child: Text(
                        "SIGNUP",
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                          Colors.purple,
                        ),
                        padding: MaterialStateProperty.all(
                          EdgeInsets.symmetric(horizontal: 106, vertical: 10),
                        ),

                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(27),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Already have an account? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, "/login");
                          },
                          child: Text(
                            " Log In ",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    SizedBox(
                      width: 320,
                      child: Row(
                        children: [
                          Expanded(
                            child: Divider(
                              height: 10,
                              thickness: 0.7,
                              color: Colors.purple[900],
                            ),
                          ),
                          Text(
                            "OR",
                            style: TextStyle(color: Colors.purple[900]),
                          ),
                          Expanded(
                            child: Divider(
                              height: 10,
                              thickness: 0.7,
                              color: Colors.purple[900],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),

                    // line of icon to sign up
                    SignUpIconsAtBottom(),

                    //////////////////
                  ],
                ),
              ),

              Positioned(
                left: 0,
                child: Image.asset("assets/icons/signup_top.png", width: 111),
              ),
              Positioned(
                bottom: 0,

                child: Image.asset("assets/images/main_bottom.png", width: 111),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SignUpIconsAtBottom extends StatelessWidget {
  const SignUpIconsAtBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 27),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.purple, width: 1),
              ),
              child: SvgPicture.asset(
                "assets/icons/google-plus.svg",
                color: Colors.purple[700],
                height: 21,
              ),
            ),
          ),
          SizedBox(width: 22),

          GestureDetector(
            onTap: () {},
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.purple, width: 1),
              ),
              child: SvgPicture.asset(
                "assets/icons/facebook.svg",
                color: Colors.purple[700],
                height: 21,
              ),
            ),
          ),
          SizedBox(width: 22),

          GestureDetector(
            onTap: () {},
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.purple, width: 1),
              ),
              child: SvgPicture.asset(
                "assets/icons/twitter.svg",
                color: Colors.purple[700],
                height: 21,
              ),
            ),
          ),
          SizedBox(width: 22),
        ],
      ),
    );
  }
}
