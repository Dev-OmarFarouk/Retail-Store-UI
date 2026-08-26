import 'package:flutter/material.dart';
import 'package:iti/NavBar/NavBar.dart';
import 'package:iti/Screens/CartScreen/CartScreen.dart';
import 'package:iti/Screens/CategoriesScreen/CategoriesScreen.dart';
import 'package:iti/Screens/Home/Home.dart';
import 'package:iti/Screens/OnBoardingScreen/onBoardingScreen.dart';
import 'package:iti/Screens/OrdersScreen/OrdersScreen.dart';
import 'package:iti/Screens/SignIn/signIn.dart';
import 'package:iti/Screens/SignUp/signUp.dart';
import 'package:iti/Screens/SplashScreen/splashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Retail Store',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.white),
      ),
      home: OnBoardingScreen(),
    );
  }
}

