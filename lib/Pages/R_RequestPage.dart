import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Pages/SubjectsPage.dart';
import 'package:project2/Widgets/CustomButton.dart';

class RecommandationRequestPage extends StatefulWidget {
  const RecommandationRequestPage({super.key});

  static String id = "RecommandationRequestPage";

  @override
  State<RecommandationRequestPage> createState() =>
      _RecommandationRequestPageState();
}

class _RecommandationRequestPageState extends State<RecommandationRequestPage> {
  // المتغيرات لتخزين القيمة المختارة
  String selectedYear = "First Year";
  String selectedSemester = "1";

  // القوائم
  final List<String> years = [
    "First Year",
    "Second Year",
    "Third Year",
    "Forth Year",
    "Fifth Year",
  ];

  final List<String> semesters = [
    "1",
    "2",
    "3",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 65,
                ),
                Row(children: [
                  SizedBox(
                    width: 42,
                  ),
                  Text(
                    "Please Enter You Info",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  )
                ]),
                SizedBox(height: 80),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Select Year",
                      style: TextStyle(color: Colors.blueGrey),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: 280,
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButton<String>(
                        value: selectedYear,
                        isExpanded: true,
                        underline: SizedBox(),
                        onChanged: (newValue) {
                          setState(() {
                            selectedYear = newValue!;
                          });
                        },
                        items: years
                            .map((year) => DropdownMenuItem(
                                  value: year,
                                  child: Text(year),
                                ))
                            .toList(),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Select Semester",
                      style: TextStyle(color: Colors.blueGrey),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: 280,
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButton<String>(
                        value: selectedSemester,
                        isExpanded: true,
                        underline: SizedBox(),
                        style: TextStyle(color: Colors.black, fontSize: 16),
                        onChanged: (newValue) {
                          setState(() {
                            selectedSemester = newValue!;
                          });
                        },
                        items: semesters
                            .map((semester) => DropdownMenuItem(
                                  value: semester,
                                  child: Text(semester),
                                ))
                            .toList(),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: CustomButton(
                    color: themeColor,
                    text: "Next",
                    onTap: () {
                      Navigator.pushNamed(context, SubjectsPage.id);
                    },
                  ),
                ),
                SizedBox(height: 10),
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
                    backgroundImage: AssetImage("assets/work-6756086_1920.png"),
                  ),
                )),
          )
        ],
      ),
    );
  }
}
