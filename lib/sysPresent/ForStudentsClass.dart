import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jmcxprj/NavigatorHelpers/Navigator.dart';
import 'package:jmcxprj/mappers/ForStudentMapper.dart';
import 'package:jmcxprj/sysPresent/CoursesList.dart';
import 'package:jmcxprj/sysPresent/FromSyllubus.dart';
import 'package:lottie/lottie.dart';

class ForStudentsClass extends StatelessWidget {


List<ForStudentMapper> forStudent = [
  ForStudentMapper(title: "Notes", lottie: "assets/images/document.json"),
  ForStudentMapper(title: "Syllabus", lottie: "assets/images/syl.json"),
  ForStudentMapper(title: "Questions", lottie: "assets/images/courses.json"),
  ForStudentMapper(title: "Timing", lottie: "assets/images/Calendar.json"),
  ForStudentMapper(title: "Why JMC?", lottie: "assets/images/qs.json"),
];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: 140.h,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: forStudent.length,
            itemBuilder: (context,index){
            return InkWell(
              onTap: (){
                forStudentNavigator(index,context);
              },
              child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        height: height*0.12,
                        width: width*0.25,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25)
                        ),
                       child: Lottie.asset(forStudent[index].lottie,),
                      ),
                      SizedBox(height: height*0.01,),
                      Text(forStudent[index].title,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),)

                    ],
                  ),
                ),
            );

            }),



    );
  }

}

void forStudentNavigator(int index, BuildContext context)
{
  switch(index)
      {
    case 0:NavHelper.push(context, CoursesListView());
    break;
    case 1: NavHelper.push(context, FromSyllubus());
    break;
  }
}

