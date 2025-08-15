import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Pages/NoPlanPage.dart';
import 'package:project2/Widgets/CardTable.dart';
import 'package:project2/Widgets/HomePublicInfoContainer.dart';
import 'package:project2/Widgets/InfoCard.dart';
import 'package:project2/Widgets/drawer.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});
  static String id = "HomePage";

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isExpanded = true;
  final double expectedGPA = 3.25;
  final double currentGPA = 2.75;
  final double maxGPA = 4.0;
  bool isTherePlan = true;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    double expectedHeight = (expectedGPA / maxGPA) * 200;
    double currentHeight = (currentGPA / maxGPA) * 200;
    bool isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: isMobile
          ? AppBar(
              title: Text("Smart Advisor"),
              backgroundColor: primaryColor,
            )
          : null,
      drawer: isMobile
          ?  AppDrawer(selectedIndex: selectedIndex)
          : null,
      body: Row(
        children: [
          if (!isMobile) AppDrawer(selectedIndex: selectedIndex),
          Expanded(
            child: ListView(
              children: [
                Card(
                  elevation: 8,
                  margin: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  color: Colors.white,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 35),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hi, Obadah!",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Start your academic improvement journey with our smart recommendations",
                              style: TextStyle(
                                  color: Colors.grey[700], fontSize: 14),
                            ),
                          ],
                        ),
                        if (!isMobile && isTherePlan == false)
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushNamed(context, NoPlanPage.id);
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.auto_fix_high,
                                      color: Colors.white),
                                  SizedBox(width: 2),
                                  Padding(
                                    padding: EdgeInsets.symmetric(vertical: 10),
                                    child: Text(
                                      "Start your recommendation request",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                if (isTherePlan)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        InfoCard(
                            icon: Icons.show_chart,
                            iconColor: Colors.blue,
                            text1: "Current Rate",
                            text2: "2.75"),
                        InfoCard(
                            icon: Icons.clear,
                            iconColor: Colors.red,
                            text1: "Sedimented Materials",
                            text2: "3"),
                        InfoCard(
                            icon: Icons.lightbulb,
                            iconColor: Colors.orangeAccent.shade400,
                            text1: "Recommendations Number",
                            text2: "12"),
                        InfoCard(
                            icon: Icons.star_rate_rounded,
                            iconColor: Colors.purple.shade700,
                            text1: "Best Recommanded",
                            text2: "Data 1"),
                      ],
                    ),
                  ),
                SizedBox(height: 10),
                if (isTherePlan)
                  Card(
                    elevation: 8,
                    margin: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    color: Colors.white,
                    child: Container(
                      margin:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Expected Rate Improvement"),
                          SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Stack(
                                      alignment: Alignment.bottomCenter,
                                      children: [
                                        Container(
                                          height: 300,
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                        Container(
                                          height: expectedHeight,
                                          decoration: BoxDecoration(
                                            color: Colors.green,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Center(
                                            child: Text(
                                              expectedGPA.toStringAsFixed(2),
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    Text("المعدل المتوقع"),
                                  ],
                                ),
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  children: [
                                    Stack(
                                      alignment: Alignment.bottomCenter,
                                      children: [
                                        Container(
                                          height: 300,
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                        Container(
                                          height: currentHeight,
                                          decoration: BoxDecoration(
                                            color: Colors.blue,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Center(
                                            child: Text(
                                              currentGPA.toStringAsFixed(2),
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    Text("المعدل الحالي"),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                isTherePlan
                    ? CardTable(
                        text1: "Subject Name",
                        text2: "Hours",
                        text3: "Difficulty",
                        text4: "Recommendation Level",
                        text21: "Data 1",
                        text22: "3",
                        text23: "Medium",
                        stars: 4,
                      )
                    : Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Image.asset(
                          "assets/artificial-intelligence-8945820.jpg",
                          width: 400,
                          height: 300,
                          fit: BoxFit.cover,
                        ),
                      ),
                SizedBox(height: 20),
                Card(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  color: Colors.white,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("How Does The Smart Recommendations System Work ?",
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 30),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          alignment: WrapAlignment.spaceBetween,
                          children: [
                            HomePublicInfoContainer(
                              color: Colors.green.shade100,
                              text1: "Recommendations",
                              text2:
                                  "Makes Allocated Recommendations To Imporve Your Rate",
                              icon: Icons.trending_up,
                              iconColor: Colors.green,
                            ),
                            HomePublicInfoContainer(
                              color: Colors.purple.shade100,
                              text1: "AI",
                              text2:
                                  "It Uses Advanced Algorithms To Determine The Best Paths",
                              icon: FontAwesomeIcons.brain,
                              iconColor: Colors.deepPurple,
                            ),
                            HomePublicInfoContainer(
                              color: Colors.blue.shade100,
                              text1: "Data Analysis",
                              text2:
                                  "System Analyzes Your Academic Record And Your Previous Performance ",
                              icon: FontAwesomeIcons.database,
                              iconColor: Colors.blue,
                            ),
                          ],
                        ),
                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
