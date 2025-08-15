import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Pages/PendingRequestPage.dart';
import 'package:project2/Widgets/FacultyTextField.dart';
import 'package:project2/Widgets/drawer.dart';

class FacultyAdminPage extends StatefulWidget {
  static String id = "FacultyAdminPage";

  @override
  State<FacultyAdminPage> createState() => _FacultyAdminPageState();
}

class _FacultyAdminPageState extends State<FacultyAdminPage> {
  int selectedIndex = 2;
  bool isExpanded = true;
  String selectedRank = "Professor";

  List<String> ranks = [
    "Professor",
    "Assistant Professor",
    "Associate Professor",
    "Lecturer",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[150],
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
      //   title: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      //     Icon(
      //       FontAwesomeIcons.book,
      //       color: Colors.white,
      //     ),
      //     SizedBox(
      //       width: 20,
      //     ),
      //     Text(
      //       'Plans Management',
      //       style: TextStyle(color: Colors.white),
      //     ),
      //   ]),
      //   backgroundColor: primaryColor,
      // ),
      body: Row(children: [
        if (isExpanded)
          AppDrawer(
            selectedIndex: selectedIndex,
          ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20,
                ),
                Text("Acadimic Information",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                SizedBox(
                  height: 10,
                ),
                Text("Please Complete Your Faculty Profile Information",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 12,
                    )),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: EdgeInsets.only(left: 30),
                  child: Text("Required Information",
                      style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: 14,
                          fontWeight: FontWeight.bold)),
                ),
                SizedBox(
                  height: 20,
                ),
                FacultyTextField(
                    icon: Icons.account_balance, hintText: "  UniverSity Name"),
                SizedBox(
                  height: 25,
                ),
                FacultyTextField(
                    icon: Icons.account_balance, hintText: "  Collage Name"),
                SizedBox(
                  height: 25,
                ),
                FacultyTextField(
                    icon: Icons.account_balance, hintText: "  Department"),
                SizedBox(
                  height: 25,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 30),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedRank,
                      isExpanded: true,
                      icon: Icon(Icons.arrow_drop_down, color: Colors.grey),
                      iconSize: 30,
                      style: TextStyle(color: Colors.black, fontSize: 16),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedRank = newValue!;
                        });
                      },
                      items:
                          ranks.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Row(
                            children: [
                              SizedBox(width: 45),
                              Icon(FontAwesomeIcons.graduationCap,
                                  color: Colors.grey, size: 20),
                              SizedBox(width: 45),
                              Text(value),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: EdgeInsets.only(left: 30),
                  child: Text("Optional Information",
                      style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: 14,
                          fontWeight: FontWeight.bold)),
                ),
                SizedBox(
                  height: 20,
                ),
                FacultyTextField(
                    icon: Icons.account_box, hintText: "  Year Of Hire"),
                SizedBox(
                  height: 25,
                ),
                FacultyTextField(
                    icon: Icons.phone, hintText: "  University Phone"),
                SizedBox(
                  height: 25,
                ),
                FacultyTextField(
                    icon: Icons.mail_rounded, hintText: "  University Email"),
                SizedBox(
                  height: 35,
                ),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, PendingRequestPage.id);
                    },
                    child: Container(
                      height: 60,
                      width: 300,
                      decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(8)),
                      child: Center(
                        child: Text(
                          "Save And Continue",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ])
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
