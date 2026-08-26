import 'package:flutter/material.dart';
import 'package:iti/Screens/SignIn/signIn.dart';
import 'package:iti/Screens/SignUp/signUp.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 44),
            Image.asset("assets/images/OnBoarding.png", height: 362),
            SizedBox(height: 70),
            Text(
              "Welcome to our app",
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xff7F4E1D), fontSize: 20, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 16),
            Text(
              "     Shop online and get groceries\ndelivered from stores to your home \nin as fast as 1 hour.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xff7F4E1D), fontSize: 16, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 51),
            ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignUp()));

                },
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xffFF5E00),fixedSize: Size.fromHeight(50), side: BorderSide(color: Color(0xffFF5E00))),
                child: Text("Sign up", style: TextStyle(color: Color(0xffFFFFFF), fontSize: 17, fontWeight: FontWeight.w500))),
            SizedBox(height: 16),
            ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignIn()));
                },
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xffFFFFFF),fixedSize: Size.fromHeight(50), side: BorderSide(color: Color(0xffFF5E00))),
                child: Text("Sign in", style: TextStyle(color: Color(0xffFF5E00), fontSize: 17, fontWeight: FontWeight.w500))),
          ],
        ),
      ),
    );
  }
}
