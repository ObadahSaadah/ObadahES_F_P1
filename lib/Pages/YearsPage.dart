import 'package:flutter/material.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Pages/MajorsPage.dart';
import 'package:project2/Widgets/YearCard.dart';
import 'package:project2/Widgets/drawer.dart';

class YearsPage extends StatefulWidget {
  YearsPage({super.key});
  static String id = "YearsPage";

  @override
  State<YearsPage> createState() => _YearsPageState();
}

class _YearsPageState extends State<YearsPage> {
  bool isExpanded = true;
  int selectedIndex = 2;
  List<String> years = [
    "First Year",
    "Second Year",
    "Third Year",
    "Forth Year",
    "Fifth Year"
  ];
  List<String> years_Levels = [
    "Level 1,2",
    "Level 3,4",
    "Level 5,6",
    "Level 7,8",
    "Level 9,10"
  ];
  List<Color> colors = [
    Colors.blue,
    Colors.green,
    Colors.purple,
    Colors.orange,
    Colors.black
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text("Select Year", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          icon: Icon(Icons.list),
          color: Colors.white,
        ),
      ),
      body: Row(children: [
        if (isExpanded) AppDrawer(selectedIndex: selectedIndex),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(12.0),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 4,
              ),
              itemCount: years.length,
              itemBuilder: (context, index) {
                return YearCard(
                  color: colors[index],
                  text1: years[index],
                  text2: years_Levels[index],
                  onTap: () {
                    Navigator.pushNamed(context, MajorsPage.id);
                  },
                );
              },
            ),
          ),
        ),
      ]),
    );
  }
}
