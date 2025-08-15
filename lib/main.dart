import 'package:flutter/material.dart';
import 'package:project2/Pages/FacultyAdminPage.dart';
import 'package:project2/Pages/HomePage.dart';
import 'package:project2/Pages/MakePlanPage.dart';
import 'package:project2/Pages/NoPlanPage.dart';
import 'package:project2/Pages/PendingRequestPage.dart';
import 'package:project2/Pages/RecommendationInfoPage.dart';
import 'package:project2/Pages/YearsPage.dart';
import 'package:project2/Pages/MajorsPage.dart';
import 'package:project2/Pages/R_RequestPage.dart';
import 'package:project2/Pages/RecommandationsPage.dart';
import 'package:project2/Pages/SignInPage.dart';
import 'package:project2/Pages/SignUpPage.dart';
import 'package:project2/Pages/MyStudentPlanPage.dart';
import 'package:project2/Pages/SubjectsPage.dart';
import 'package:project2/Provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProviderService(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          SignUpPage.id: (context) => SignUpPage(),
          SignInPage.id: (context) => SignInPage(),
          SubjectsPage.id: (context) => SubjectsPage(),
          RecommendedSubjectsPage.id: (context) => RecommendedSubjectsPage(),
          MyStudentPlanPage.id: (context) => MyStudentPlanPage(),
          RecommandationRequestPage.id: (context) =>
              RecommandationRequestPage(),
          YearsPage.id: (context) => YearsPage(),
          MajorsPage.id: (context) => MajorsPage(),
          HomePage.id: (context) => HomePage(),
          FacultyAdminPage.id: (context) => FacultyAdminPage(),
          MakePlanPage.id: (context) => MakePlanPage(),
          NoPlanPage.id: (context) => NoPlanPage(),
          PendingRequestPage.id: (context) => PendingRequestPage(),
          RecommendationInfoPage.id: (context) => RecommendationInfoPage(),
        },
        initialRoute: HomePage.id,
      ),
    );
  }
}
