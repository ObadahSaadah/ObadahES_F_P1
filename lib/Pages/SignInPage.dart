import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Pages/HomePage.dart'; 
import 'package:project2/Pages/SignUpPage.dart'; 
import 'package:project2/Widgets/CustomButton.dart';
import 'package:project2/Widgets/MyTextField.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  static String id = "SignInPage";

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
                  height: 75,
                ),
                Row(children: [
                  SizedBox(
                    width: 42,
                  ),
                  Text(
                    "Sign In To Continue",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  )
                ]),
                SizedBox(
                  height: 125,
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
                SizedBox(
                  height: 10,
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
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: CustomButton(
                    color: themeColor,
                    text: "Sign in",
                    onTap: () {
                      Navigator.pushReplacementNamed(context, HomePage.id);
                    },
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "don't have an account?",
                      style: TextStyle(color: Colors.black),
                    ),
                    TextButton(
                      child: Text(
                        "sign up",
                        style: TextStyle(color: themeColor),
                      ),
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, SignUpPage.id);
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
