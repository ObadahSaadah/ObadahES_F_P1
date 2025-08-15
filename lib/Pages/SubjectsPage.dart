import 'package:flutter/material.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Pages/RecommandationsPage.dart';
import 'package:project2/Widgets/YearSection.dart';
import 'package:project2/Widgets/subjectsdrawer.dart';

class SubjectsPage extends StatefulWidget {
  const SubjectsPage({super.key});
  static String id = "SubjectsPage";

  @override
  State<SubjectsPage> createState() => _SubjectsPageState();
}

class _SubjectsPageState extends State<SubjectsPage> {
  List<String> selectedSubjects = [];
  bool isExpanded = true;

  List<String> firstYearSubjects = [
    "Algorithms",
    "Mathematics",
    "Science",
    "Data 1",
    "Arabic",
    "Programming 1",
    "Physics",
    "Chemistry",
  ];

  List<String> secondYearSubjects = [
    "Data 2",
    "Programming 2",
    "Programming 3",
    "English",
    "History",
    "Biology",
    "Statistics",
    "Calculus",
  ];

  List<String> thirdYearSubjects = [
    "Database",
    "Networking",
    "AI",
    "Machine Learning",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          if (isExpanded)
            SubjectDrawer(
              drawerItems: selectedSubjects,
              onRemoveItem: (subject) {
                setState(() {
                  selectedSubjects.remove(subject);
                });
              },
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(thickness: 0.8, color: Colors.grey),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Please Select The Failed Subjects",
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Divider(thickness: 0.8, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListView(
                      children: [
                        YearSection(
                          yearTitle: "First Year",
                          yearSubjects: firstYearSubjects,
                          selectedSubjects: selectedSubjects,
                          onSubjectTap: (subject) {
                            setState(() {
                              if (!selectedSubjects.contains(subject)) {
                                selectedSubjects.add(subject);
                              }
                            });
                          },
                        ),
                        SizedBox(height: 20),
                        YearSection(
                          yearTitle: "Second Year",
                          yearSubjects: secondYearSubjects,
                          selectedSubjects: selectedSubjects,
                          onSubjectTap: (subject) {
                            setState(() {
                              if (!selectedSubjects.contains(subject)) {
                                selectedSubjects.add(subject);
                              }
                            });
                          },
                        ),
                        SizedBox(height: 20),
                        YearSection(
                          yearTitle: "Third Year",
                          yearSubjects: thirdYearSubjects,
                          selectedSubjects: selectedSubjects,
                          onSubjectTap: (subject) {
                            setState(() {
                              if (!selectedSubjects.contains(subject)) {
                                selectedSubjects.add(subject);
                              }
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushReplacementNamed(
            context,
            RecommendedSubjectsPage.id,
            arguments: selectedSubjects,
          );
        },
        label: Text('Confirm Selection', style: TextStyle(color: Colors.white)),
        icon: Icon(Icons.arrow_forward, color: Colors.white),
        backgroundColor: primaryColor,
      ),
    );
  }
}
