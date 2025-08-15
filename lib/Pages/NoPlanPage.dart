import 'package:flutter/material.dart';
import 'package:project2/Pages/RecommendationInfoPage.dart';
import 'package:project2/Widgets/drawer.dart';

class NoPlanPage extends StatefulWidget {
  NoPlanPage({super.key});
  static String id = "NoPlanPage";

  @override
  State<NoPlanPage> createState() => _NoPlanPageState();
}

class _NoPlanPageState extends State<NoPlanPage> {
  bool isExpanded = true;
  final double expectedGPA = 3.25;
  final double currentGPA = 2.75;
  final double maxGPA = 4.0;
  bool isTherePlan = false;
  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          if (isExpanded) AppDrawer(selectedIndex: selectedIndex),
          Expanded(
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(color: Colors.white54),
                  child: Padding(
                    padding: EdgeInsets.all(60),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Flex(
                          direction: constraints.maxWidth > 600
                              ? Axis.horizontal
                              : Axis.vertical,
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Spacer(
                              flex: 1,
                            ),
                            SizedBox(
                              width: constraints.maxWidth > 600
                                  ? constraints.maxWidth * 0.45
                                  : double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 0),
                                    child: Text(
                                      'Shape Your\nAcademic Future\nwith AI!',
                                      style: TextStyle(
                                        fontSize: 45,
                                        fontWeight: FontWeight.bold,
                                        foreground: Paint()
                                          ..shader = LinearGradient(
                                            colors: <Color>[
                                              Colors.purple,
                                              Colors.pink,
                                            ],
                                          ).createShader(
                                            Rect.fromLTWH(
                                                0.0, 0.0, 200.0, 70.0),
                                          ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 20),
                                  Text(
                                    'Let AI build your optimal study plan and boost your GPA',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 30),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pushNamed(
                                          context, RecommendationInfoPage.id);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 28, vertical: 12),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.purple,
                                            Colors.pink,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 10),
                                            child: Text(
                                              "Start Your Plan Now",
                                              style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white),
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(
                                            weight: 10,
                                            size: 20,
                                            Icons.rocket_launch,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(
                              flex: 1,
                            ),
                            SizedBox(
                              width: constraints.maxWidth * 0.45,
                              child: Image.asset(
                                'assets/brain1.jpg',
                                fit: BoxFit.contain,
                              ),
                            ),
                            Spacer(
                              flex: 1,
                            ),
                          ],
                        );
                      },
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
