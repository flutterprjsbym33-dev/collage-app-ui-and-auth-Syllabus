import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jmcxprj/Utilities/Coursemapper.dart';

class CoursesClass extends StatelessWidget {
  final List<CoursesMapper> courses = [
    CoursesMapper(
      title: "Bachelor In Computer\nApplications",
      descrip: "The primary goal is to produce qualified software developers, network administrators, system analysts. ",
      images: ['assets/images/dilli.jpg', 'assets/images/punnetsir.jpg', 'assets/images/bhsir.jpg'],
      color: Colors.blue.shade800,
    ),
    CoursesMapper(
      title: "Bachelor of Business\nStudies",
      descrip: "This course aims to develop students into competent managers for the business and social sectors. ",
      images: ['assets/images/profile1.png', 'assets/images/profile2.png', 'assets/images/profile3.png'],
      color: Colors.blueAccent,
    ),
    CoursesMapper(
      title: "Bachelor of Education",
      descrip: "The program aims to equip students with the necessary pedagogical skills, subject knowledge, and professional ethics.",
      images: ['assets/images/profile3.png', 'assets/images/profile1.png', 'assets/images/profile2.png'],
      color: Colors.deepOrangeAccent,
    ),
    CoursesMapper(
      title: "Master of Business\nStudies",
      descrip: "This postgraduate program is designed to provide in-depth knowledge and specialized skills in business administration.",
      images: ['assets/images/dilli.jpg', 'assets/images/profile1.png', 'assets/images/profile2.png'],
      color: Colors.purple,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SizedBox(
      height: 210.h,

      // slightly taller for card visibility
      child: PageView.builder(

        scrollDirection: Axis.horizontal,

        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          return Padding(
            padding: const EdgeInsets.only(left: 5, bottom: 5,right: 12),
            child: Card(
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              color: course.color,
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.only(left: 10, top: 16, bottom: 0, right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.title,
                          style:  TextStyle(
                            height: 1.2,
                            color: Colors.white,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                         SizedBox(height: height*0.01),
                        Text(
                          course.descrip,
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 14.sp,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    SizedBox(
                      height: 60,
                      width: width * 0.6,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          for (int i = 0; i < 3; i++)
                            Positioned(
                              left: i * 38,
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 2),
                                  image: DecorationImage(
                                    image: AssetImage(course.images[i]),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}