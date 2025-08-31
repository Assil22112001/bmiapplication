import 'package:bmi_application/screens/home_screen.dart';
import 'package:flutter/material.dart';

class BmiApplication extends StatelessWidget {
  const BmiApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xff1C2135),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xff24263B),
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: HomeScreen(),
    );
  }
}
