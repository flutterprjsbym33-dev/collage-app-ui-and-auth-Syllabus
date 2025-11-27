import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class SignUpScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _SignUpScreen();
}

class _SignUpScreen extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(

      body: SafeArea(child: Padding(
          padding:EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                    height:height*0.12,width: 100.w,
                    child: Image.asset('assets/images/jmc.png',fit: BoxFit.cover,)),
              ),
              SizedBox(
                height: height*0.01),
              //Lottie.asset('assets/images/jmcc.json'),
              SizedBox(
                height: height*0.05,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text("SignIn",style: TextStyle(fontSize: 22.sp,fontWeight: FontWeight.bold,color: Colors.white),)),
              SizedBox(height: height*0.01,),
              Container(height:height*0.2,
              width: 300.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: BoxBorder.all()
              ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      Expanded(
                        flex: 1,
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Full Name",
                              suffixIcon: Icon(Icons.account_circle),
                              border: InputBorder.none
                            ),
                          )),
                      Divider(color: Colors.black87,),
                      Expanded(
                          flex: 1,
                          child: TextField(
                            decoration: InputDecoration(
                                hintText: "Email",
                                suffixIcon: Icon(Icons.email),
                                border: InputBorder.none
                            ),
                          )),
                      Divider(color: Colors.black87,),
                      Expanded(
                          flex: 1,
                          child: TextField(
                            decoration: InputDecoration(
                                hintText: "Password",
                                suffixIcon: Icon(Icons.password),
                                border: InputBorder.none
                            ),
                          ))
                    ],
                  ),
                ),
              )
          
              
            ],
          ),
        ),
      )),


    );
  }

}