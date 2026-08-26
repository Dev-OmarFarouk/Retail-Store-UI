import 'package:flutter/material.dart';
import 'package:iti/NavBar/NavBar.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        Text("Sign In", style: TextStyle(color: Color(0xffFF5E00), fontSize: 24, fontWeight: FontWeight.w400)),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
            child: Icon(Icons.arrow_back_ios_new_outlined, color: Color(0xffFF5E00),)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 23),
              Image.asset("assets/images/SignIn.png", height: 272),
              SizedBox(height: 64),
              Text(
                "Enter your Email and\npassword to access your account",
                textAlign: TextAlign.left,
                style: TextStyle(color: Color(0xff6D3805), fontSize: 18, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 18),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Email",
                  hintStyle: TextStyle(color: Color(0xffAC8E71)),
                  filled: true,
                  fillColor: Color(0xffF3F3F3),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Color(0xffF3F3F3))
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Color(0xffFF5E00))
                  ),
                ),
              ),
              SizedBox(height: 18),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Password",
                  hintStyle: TextStyle(color: Color(0xffAC8E71)),
                  suffixIcon: Icon(Icons.remove_red_eye, color: Color(0xffFF5E00),),
                  filled: true,
                  fillColor: Color(0xffF3F3F3),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Color(0xffF3F3F3))
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(color: Color(0xffFF5E00))
                  ),
                ),
              ),
              SizedBox(height: 9),
              Text(
                "Forgot Password",
                textAlign: TextAlign.end,
                style: TextStyle(color: Color(0xffFF5E00), fontSize: 14, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 32),
              ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Navbar()));

                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xffFF5E00),fixedSize: Size.fromHeight(50), side: BorderSide(color: Color(0xffFF5E00))),
                  child: Text("Sign in", style: TextStyle(color: Color(0xffFFFFFF), fontSize: 20, fontWeight: FontWeight.bold))),
              SizedBox(height: 13),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don’t have an account? ",
                    style: TextStyle(color: Color(0xff7F4E1D), fontSize: 16, fontWeight: FontWeight.w400),
                  ),
                  Text(
                      "Sign Up",
                    style: TextStyle(color: Color(0xffFF5E00), fontSize: 16, fontWeight: FontWeight.w400),
                  ),
                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}
