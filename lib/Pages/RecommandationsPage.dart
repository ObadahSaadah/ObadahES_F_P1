import 'package:flutter/material.dart';
import 'package:project2/Models/SubjectModel.dart';
import 'package:project2/Pages/MyStudentPlanPage.dart';
import 'package:project2/Widgets/SubjectsCardContainer.dart';
import 'package:project2/Widgets/drawer.dart';

class RecommendedSubjectsPage extends StatefulWidget {
  static String id = "RecommendedSubjectsPage";
  @override
  State<RecommendedSubjectsPage> createState() =>
      _RecommendedSubjectsPageState();
}

class _RecommendedSubjectsPageState extends State<RecommendedSubjectsPage> {
  bool isExpanded = true;
  int selectedIndex = 1;
  Map<String, List<Subject>> selectedSubjects = {};

  final Map<String, List<Subject>> recommendedSubjects = {
    'First Year Subjects': [
      Subject(name: 'Calculus I', credits: 3, difficulty: 'Medium', year: 1),
      Subject(name: 'Physics I', credits: 4, difficulty: 'High', year: 1),
    ],
    'Second Year Subjects': [
      Subject(name: 'Data Structures', credits: 3, difficulty: 'High', year: 2),
      Subject(
          name: 'Database Systems', credits: 3, difficulty: 'Medium', year: 2),
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[150],
      body: Row(children: [
        if (isExpanded) AppDrawer(selectedIndex: selectedIndex),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.smart_toy, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'AI Recommendations generated just for you!',
                        style: TextStyle(color: Colors.blue[900]),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Based on your previous academic performance',
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
                SizedBox(height: 16),
                Expanded(
                  child: ListView(
                    children: recommendedSubjects.entries.map((entry) {
                      return SubjectsCardContainer(
                          onTap: (subject) {
                            setState(() {
                              subject.isSelected = !subject.isSelected;

                              if (subject.isSelected) {
                                if (!selectedSubjects.containsKey(entry.key)) {
                                  selectedSubjects[entry.key] = [];
                                }
                                selectedSubjects[entry.key]!.add(subject);
                              } else {
                                selectedSubjects[entry.key]?.remove(subject);

                                if (selectedSubjects[entry.key]?.isEmpty ??
                                    true) {
                                  selectedSubjects.remove(entry.key);
                                }
                              }
                            });
                          },
                          title: entry.key,
                          subjects: entry.value,
                          buttonText: '',
                          color: Colors.blue,
                          width: 420);
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushReplacementNamed(context, MyStudentPlanPage.id,
              arguments: selectedSubjects);
        },
        label: Text('Confirm Selection', style: TextStyle(color: Colors.white)),
        icon: Icon(Icons.check, color: Colors.white),
        backgroundColor: Color.fromARGB(255, 7, 204, 14),
      ),
    );
  }
}
