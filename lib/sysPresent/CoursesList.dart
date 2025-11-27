import 'package:flutter/material.dart';
import 'package:jmcxprj/NavigatorHelpers/Navigator.dart';
import 'package:jmcxprj/sysPresent/SemesterView.dart';

class CoursesListView extends StatelessWidget {

  List<String> courses = [
    "Bachelor of Computer Applications (BCA)",
    "Bachelor of Business Studies (BBS)",
    "Bachelor of Education (BED)",
    "Master of Business\nStudies (MBS)",
    "LAW",
    "Bachelor of Social Work (BSW)"
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
   return Scaffold(
     body: SafeArea(
         child: Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
         child: ListView.builder(
           itemCount: courses.length,
             scrollDirection: Axis.vertical,
             itemBuilder:(context,index)=>Padding(
               padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 8),
               child: GestureDetector(
                 onTap: (){
                   NavHelper.push(context, SemesterListView(isSemester: index == 0 ? true : false,));

                 },
                 child: Container(
                   height: height*0.08,width: double.infinity,
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(20),
                         border: BoxBorder.all(color: Colors.black),
                   ),
                   child: Center(child: Text(courses[index],style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),),
                 ),
               ),
             ) ))
     ),
   );
  }

}