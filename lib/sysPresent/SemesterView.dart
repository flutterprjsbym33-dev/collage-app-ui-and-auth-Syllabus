import 'package:flutter/material.dart';

class SemesterListView extends StatelessWidget {

  bool isSemester;
  SemesterListView({required this.isSemester});

  List<String> Semcourses = [
    "First Semester",
    "Second Semester",
    "Third Semester",
    "Fourth Semester",
    "Fifth Semester",
    "Sixth Semester",
    "Seventh Semester",
   "Eight Semester"
  ];

  List<String> Yrscourses = [
    "First Year",
    "Second Year",
    "Third Year",
    "Fourth Year",
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
          child: Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              child: ListView.builder(
                  itemCount:  isSemester ?Semcourses.length : Yrscourses.length,
                  scrollDirection: Axis.vertical,
                  itemBuilder:(context,index)=>Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 8),
                    child: GestureDetector(
                      onTap: (){

                      },
                      child: Container(
                        height: height*0.08,width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: BoxBorder.all(color: Colors.black),
                        ),
                        child: Center(child: Text( isSemester ?Semcourses[index]:Yrscourses[index],style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),),
                      ),
                    ),
                  ) ))
      ),
    );
  }

}