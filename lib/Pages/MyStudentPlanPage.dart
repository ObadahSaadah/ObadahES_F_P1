import 'package:flutter/material.dart';
import 'package:project2/Models/SubjectModel.dart';
import 'package:project2/Pages/NoPlanPage.dart';
import 'package:project2/Widgets/SubjectsCardContainer.dart';
import 'package:project2/Widgets/drawer.dart';

class MyStudentPlanPage extends StatefulWidget {
  static String id = "MyStudentPlanPage";

  @override
  State<MyStudentPlanPage> createState() => _MyStudentPlanPageState();
}

class _MyStudentPlanPageState extends State<MyStudentPlanPage> {
  bool isExpanded = true;
  bool isTherePlan = true;
  int selectedIndex = 1;
 
  late Map<String, List<Subject>> selectedSubjectsBySemester;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)!.settings.arguments;

    selectedSubjectsBySemester =
        (args != null) ? Map<String, List<Subject>>.from(args as Map) : {};

    if (selectedSubjectsBySemester.isEmpty) {
      isTherePlan = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[150],
      body: isTherePlan
          ? Row(
              children: [
                if (isExpanded) AppDrawer(selectedIndex: selectedIndex),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView(
                            children: selectedSubjectsBySemester.entries.map(
                              (entry) {
                                return SubjectsCardContainer(
                                  isRemoved: true,
                                  title: entry.key,
                                  subjects: entry.value,
                                  buttonText: "Remove",
                                  color: Colors.red.shade400,
                                  width: 100,
                                  onTap: (subject) {
                                    setState(() {
                                       entry.value.remove(subject);

                                      if (entry.value.isEmpty) {
                                        selectedSubjectsBySemester
                                            .remove(entry.key);
                                      }

                                       if (selectedSubjectsBySemester.isEmpty) {
                                        isTherePlan = false;
                                      }
                                    });
                                  },
                                );
                              },
                            ).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : NoPlanPage(),
    );
  }
}
