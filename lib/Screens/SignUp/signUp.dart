import 'package:flutter/material.dart';
import 'package:iti/NavBar/NavBar.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        Text("Sign Up", style: TextStyle(color: Color(0xffFF5E00), fontSize: 24, fontWeight: FontWeight.w400)),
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
              SizedBox(height: 7),
              Image.asset("assets/images/SignUp.png", height: 278),
              SizedBox(height: 13),
              Text(
                "Please enter your information to\ncreate an account.",
                textAlign: TextAlign.left,
                style: TextStyle(color: Color(0xff7F4E1D), fontSize: 18, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 36),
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
              SizedBox(height: 18),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Confirm Password",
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
              SizedBox(height: 41),
              ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Navbar()));

                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xffFF5E00),fixedSize: Size.fromHeight(50), side: BorderSide(color: Color(0xffFF5E00))),
                  child: Text("Sign up", style: TextStyle(color: Color(0xffFFFFFF), fontSize: 17, fontWeight: FontWeight.w400))),
            ],
          ),
        ),
      ),
    );
  }
}
