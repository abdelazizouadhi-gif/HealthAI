import 'package:flutter/material.dart';
import 'package:frontend/shared.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                    Image.asset('images/HealthAI_Logo.png',height: 80,width: 80,),
                  Text(
                    "Health",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: SharedColors.black,
                    ),
                  ),
                  Text(
                    "AI",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: SharedColors.red,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Text(
                    "Your Health,",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: SharedColors.black,
                    ),
                  ),
                  Text(
                    " Smarter.",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: SharedColors.red,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
        
              Text(
                "Track your health, manage your medications,and get personalized insights with your Al health companion.",
                style: TextStyle(fontSize: 19, color: SharedColors.grey),
              ),
              
              SizedBox(height: 20),
              Text(
                "Full Name",
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: SharedColors.black,
                ),
              ),
              SizedBox(height: 10),
        
              TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(20),
                  isDense: true,
                  prefixIcon: Icon(Icons.person_outline,size: 25,),
                  prefixIconConstraints: BoxConstraints(
                    minWidth: 60,
                  ),
                  hintText: "Your name",
                  hintStyle: TextStyle(fontSize: 19, color: SharedColors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Email Address",
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: SharedColors.black,
                ),
              ),
              SizedBox(height: 10),
        
              TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(20),
                  isDense: true,
                  prefixIcon: Icon(Icons.auto_awesome,size: 25,),
                  prefixIconConstraints: BoxConstraints(
                    minWidth: 60,
                  ),
                  hintText: "you@gmail.com",
                  hintStyle: TextStyle(fontSize: 19, color: SharedColors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Password",
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: SharedColors.black,
                ),
              ),
              SizedBox(height: 10),
        
              TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(20),
                  isDense: true,
                  prefixIcon: Icon(Icons.lock_outline_rounded,size: 25,),
                  prefixIconConstraints: BoxConstraints(
                    minWidth: 60,
                  ),
                  suffixIconConstraints: BoxConstraints(
                    minWidth: 60,
                  ),
                  suffixIcon: Icon(Icons.remove_red_eye_outlined,size: 25,),
                  hintText: "At least 8 characters",
                  hintStyle: TextStyle(fontSize: 19, color: SharedColors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
        
              SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 70,
                  child:ElevatedButton(
                 style: ElevatedButton.styleFrom(
                  backgroundColor: SharedColors.red, //
        
                ),
                onPressed: (){},
               child: Text("Create Account",
                  style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold,color: Colors.white))),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.center,
                child: Text(
                  "or continue with",
                  style: TextStyle(fontSize: 19, color: SharedColors.grey),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    width: 200,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(width: 1, color: Colors.grey),
                    ),
                    child: Row(
                      children: [
                    Image.asset('images/google.webp',height: 30,width: 30,),
                        Text(
                          "Google",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: SharedColors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    width: 200,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(width: 1, color: Colors.grey),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.apple, size: 40),
                        Text(
                          "  Apple",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: SharedColors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
        
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account ?  ",
                    style: TextStyle(fontSize: 19, color: SharedColors.grey),
                  ),
                  Text(
                    "Login",
                    style: TextStyle(
                      fontSize: 19,
                      color: SharedColors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
