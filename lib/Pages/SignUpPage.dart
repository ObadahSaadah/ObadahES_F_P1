import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Pages/HomePage.dart';
import 'package:project2/Pages/SignInPage.dart';
import 'package:project2/Widgets/CustomButton.dart';
import 'package:project2/Widgets/MyTextField.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  static String id = "SignUpPage";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: primaryColor,
      //   centerTitle: true,
      //   title: Text(
      //     "AI Recommandations System",
      //     style: TextStyle(
      //       color: Colors.white,
      //     ),
      //   ),
      // ),
      body: Row(
        children: [
          Expanded(
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 60,
                ),
                Row(children: [
                  SizedBox(
                    width: 42,
                  ),
                  Text(
                    "Sign Up",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  )
                ]),
                SizedBox(
                  height: 60,
                ),
                Row(
                  // mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // SizedBox(width: 150),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(children: [
                            SizedBox(
                              width: 44,
                            ),
                            Text(
                              "First Name",
                              style: TextStyle(color: Colors.blueGrey),
                            ),
                          ]),
                          MyTextField(text: "First Name", hight: 60, width: 280)
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(children: [
                            SizedBox(
                              width: 44,
                            ),
                            Text(
                              "Last Name",
                              style: TextStyle(color: Colors.blueGrey),
                            ),
                          ]),
                          MyTextField(text: "Last Name", hight: 60, width: 280)
                        ],
                      ),
                    ),
                    // SizedBox(width: 50),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Email",
                      style: TextStyle(color: Colors.blueGrey),
                    ),
                    MyTextField(text: "Email", hight: 60, width: 280)
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Password",
                      style: TextStyle(color: Colors.blueGrey),
                    ),
                    MyTextField(text: "Password", hight: 60, width: 280)
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Confirm Password",
                      style: TextStyle(color: Colors.blueGrey),
                    ),
                    MyTextField(text: "Confirm Password", hight: 60, width: 280)
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                CustomButton(
                  color: themeColor,
                  text: "Sign up",
                  onTap: () {
                    Navigator.pushReplacementNamed(context, HomePage.id);
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "already have an account?",
                      style: TextStyle(color: Colors.black),
                    ),
                    TextButton(
                      child: Text(
                        "sign in",
                        style: TextStyle(color: themeColor),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, SignInPage.id);
                      },
                    ),
                  ],
                )
              ],
            ),
          ),
          Container(
            height: 500,
            child: VerticalDivider(
              color: Colors.grey,
              thickness: 1,
            ),
          ),
          Expanded(
            child: Container(
                color: Colors.blue,
                child: Center(
                  child: CircleAvatar(
                    radius: 300,
                    foregroundColor: Colors.white,
                    backgroundImage:
                        AssetImage("assets/ai-generated-8631492.jpg"),
                  ),
                )),
          )
        ],
      ),
    );
  }
}
