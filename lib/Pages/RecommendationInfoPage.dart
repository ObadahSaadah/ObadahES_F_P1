import 'package:flutter/material.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Pages/YearsPage.dart';
import 'package:project2/Widgets/drawer.dart';

class RecommendationInfoPage extends StatefulWidget {
  RecommendationInfoPage({super.key});
  static String id = "RecommendationInfoPage";

  @override
  State<RecommendationInfoPage> createState() => _RecommendationInfoPageState();
}

class _RecommendationInfoPageState extends State<RecommendationInfoPage> {
  bool isExpanded = true;
  int selectedIndex = 1;

  String selectedSemester = 'Fall';
  String selectedYear = '2025';
  String selectedMajor = 'Programming';

  double desiredCreditHours = 15;

  List<String> semesters = ['Fall', 'Spring', 'Summer'];
  List<String> years = ['2023', '2024', '2025', '2026', '2027'];
  List<String> majors = ['Programming', 'AI', 'Networks'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Row(children: [
        if (isExpanded) AppDrawer(selectedIndex: selectedIndex),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    "Let's Build Your Perfect Study Plan!",
                    style: TextStyle(color: primaryColor, fontSize: 25),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    "Fill In Your Details And Let AI Recommend The Best Plan For You",
                    style: TextStyle(color: Colors.grey[700], fontSize: 15),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      color: Colors.white,
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                        width: 500,
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Current Semester",
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey[700],
                              ),
                            ),
                            SizedBox(height: 5),
                            DropdownButton<String>(
                              value: selectedSemester,
                              isExpanded: true,
                              onChanged: (newValue) {
                                setState(() {
                                  selectedSemester = newValue!;
                                });
                              },
                              items: semesters
                                  .map<DropdownMenuItem<String>>(
                                      (String value) =>
                                          DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value),
                                          ))
                                  .toList(),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Current Year",
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey[700],
                              ),
                            ),
                            SizedBox(height: 5),
                            DropdownButton<String>(
                              value: selectedYear,
                              isExpanded: true,
                              onChanged: (newValue) {
                                setState(() {
                                  selectedYear = newValue!;
                                });
                              },
                              items: years
                                  .map<DropdownMenuItem<String>>(
                                      (String value) =>
                                          DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value),
                                          ))
                                  .toList(),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Your Major (Optional)",
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey[700],
                              ),
                            ),
                            SizedBox(height: 5),
                            DropdownButton<String>(
                              value: selectedMajor,
                              isExpanded: true,
                              onChanged: (newValue) {
                                setState(() {
                                  selectedMajor = newValue!;
                                });
                              },
                              items: majors
                                  .map<DropdownMenuItem<String>>(
                                      (String value) =>
                                          DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value),
                                          ))
                                  .toList(),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Desired Credit Hours",
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey[700],
                              ),
                            ),
                            SizedBox(height: 5),
                            Slider(
                              value: desiredCreditHours,
                              min: 12,
                              max: 21,
                              divisions: 9,
                              label: desiredCreditHours.round().toString(),
                              activeColor: primaryColor,
                              inactiveColor: Colors.blue[100],
                              onChanged: (value) {
                                setState(() {
                                  desiredCreditHours = value;
                                });
                              },
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('12'),
                                Text('21'),
                              ],
                            ),
                            SizedBox(height: 30),
                            ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pushNamed(context, YearsPage.id);
                              },
                              icon: Icon(
                                Icons.psychology_alt,
                                color: Colors.white,
                              ),
                              label: Text(
                                "Generate My Study Plan",
                                style: TextStyle(color: Colors.white),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF007BFF),
                                padding: EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                minimumSize: Size(double.infinity, 50),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Card(
                      color: Colors.white,
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                        width: 300,
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/robot1.jpg',
                              width: 300,
                              height: 300,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(height: 10),
                            Text(
                              "AI Assistant Status",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 16,
                                  color: Colors.blue,
                                ),
                                SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    "Fill in all required fields to get your personalized study plan",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
