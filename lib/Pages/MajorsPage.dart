import 'package:flutter/material.dart';
import 'package:project2/Pages/MakePlanPage.dart';
import 'package:project2/Widgets/YearCard.dart';
import 'package:project2/Widgets/drawer.dart';

class MajorsPage extends StatefulWidget {
  MajorsPage({super.key});
  static String id = "MajorsPage";

  @override
  State<MajorsPage> createState() => _MajorsPageState();
}

class _MajorsPageState extends State<MajorsPage> {
  bool isExpanded = true;
  int selectedIndex = 2;

  List<Color> colors = [
    Colors.blue,
    Colors.green,
    Colors.purple,
    Colors.orange,
    Colors.black
  ];

  List<String> majors = [
    "Programming",
    "AI",
    "Networks",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      // appBar: AppBar(
      //   backgroundColor: primaryColor,
      //   title:
      //       const Text("Select Major", style: TextStyle(color: Colors.white)),
      //   centerTitle: true,
      //   leading: IconButton(
      //     onPressed: () {
      //       isExpanded = !isExpanded;
      //     },
      //     icon: Icon(Icons.list),
      //     color: Colors.white,
      //   ),
      // ),
      body: Row(children: [
        if (isExpanded) AppDrawer(selectedIndex: selectedIndex),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio:
                    4,
              ),
              itemCount: majors.length, 
              itemBuilder: (context, index) {
                return YearCard(
                  text1: majors[index],
                  color: colors[index],
                  onTap: () {
                    Navigator.pushNamed(context, MakePlanPage.id);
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
