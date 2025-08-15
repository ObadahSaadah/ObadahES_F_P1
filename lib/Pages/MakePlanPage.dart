import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Widgets/PlanInfoContainer.dart';
import 'package:project2/Widgets/PlanTable.dart';
import 'package:project2/Widgets/PlanToolButton.dart';
import 'package:project2/Widgets/drawer.dart';

class MakePlanPage extends StatefulWidget {
  static String id = "MakePlanPage";
  MakePlanPage({super.key});

  @override
  State<MakePlanPage> createState() => _MakePlanPageState();
}

class _MakePlanPageState extends State<MakePlanPage> {
  final List<Map<String, dynamic>> planSubjects = [
    {
      "id": 1,
      "Course Code": 235454,
      "Course Name": "Data 1",
      "Credit Hours": "3",
      "Prerequisite": "_",
      "Status": true
    },
    {
      "id": 2,
      "Course Code": 235455,
      "Course Name": "Algorithms",
      "Credit Hours": "3",
      "Prerequisite": "Data 1",
      "Status": false
    },
    {
      "id": 3,
      "Course Code": 235456,
      "Course Name": "OS",
      "Credit Hours": "4",
      "Prerequisite": "Data 1",
      "Status": true
    },
  ];

  bool isExpanded = true;
  int selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Row(
        children: [
          if (isExpanded) AppDrawer(selectedIndex: selectedIndex),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // Header Bar
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2))
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Your Plans",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                      Container(
                        decoration: BoxDecoration(
                            color: primaryColor,
                            borderRadius: BorderRadius.circular(8)),
                        padding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Row(children: [
                          Icon(Icons.save, color: Colors.white),
                          SizedBox(width: 8),
                          Text("Save", style: TextStyle(color: Colors.white))
                        ]),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                // Toolbar
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 30),
                  decoration: BoxDecoration(
                      color: Colors.white54,
                      borderRadius: BorderRadius.circular(8)),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [
                        PlanToolButton(
                            text: "Semester 1",
                            icon: Icons.arrow_drop_down_sharp),
                        SizedBox(width: 10),
                        PlanToolButton(
                            color: Colors.green,
                            text: "Add Semester",
                            textColor: Colors.white,
                            icon: Icons.add,
                            iconColor: Colors.white)
                      ]),
                      Row(children: [
                        PlanToolButton(
                            text: "Import Plan", icon: Icons.upload_sharp),
                        SizedBox(width: 10),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(width: 0.4),
                            color: Colors.white,
                          ),
                          width: 220,
                          height: 50,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Create Automatically Plan",
                                style: TextStyle(color: Colors.black),
                              ),
                              SizedBox(width: 2),
                              Icon(Icons.auto_fix_high),
                            ],
                          ),
                        ),
                      ]),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                // Table with constrained height
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: 400),
                    child: PlanTable(
                      users: planSubjects,
                      columnNames: [
                        "id",
                        "Course Code",
                        "Course Name",
                        "Credit Hours",
                        "Prerequisite",
                        "Status"
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: DottedBorder(
                    color: Colors.black,
                    strokeWidth: 2,
                    dashPattern: [6, 3],
                    borderType: BorderType.RRect,
                    radius: Radius.circular(12),
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: 45,
                        alignment: Alignment.center,
                        color: Colors.white,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add),
                              SizedBox(width: 4),
                              Text("Add New Subject",
                                  style: TextStyle(fontWeight: FontWeight.bold))
                            ]),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),

                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  color: Colors.white54,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Plan Info",
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                        SizedBox(
                          height: 30,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            PlanInfoContainer(
                                color: Colors.white,
                                text1: "Total Hours",
                                text2: "18"),
                            PlanInfoContainer(
                                color: Colors.white,
                                text1: "Remaining Subjects",
                                text2: "6"),
                            PlanInfoContainer(
                                text1: "Remaining Subjects",
                                text2: "6",
                                color: Colors.white54),
                          ],
                        ),
                        SizedBox(
                          height: 30,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
