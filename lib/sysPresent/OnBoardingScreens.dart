import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jmcxprj/auth/screens/SignUpScree.dart';
import 'package:jmcxprj/mappers/OnBoardingMapper.dart';
import 'package:jmcxprj/sysPresent/SignUPScreen.dart';


class OnBoardingScreens extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _OnOnBoardingScreens();

}

class _OnOnBoardingScreens extends State<OnBoardingScreens>{
  PageController pageController = PageController();
  int currentIndex = 0;
  
  
  void nextPage(){
    if(currentIndex<onBoarding.length-1)
      {
        pageController.nextPage(duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,);
      }
    else{
      Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUpScreenn()));
    }
  }

  List<OnBoardingMapper> onBoarding = [
    OnBoardingMapper(
      image: 'assets/images/img1.png',
      title: 'Explore Diverse Courses',
      descp: 'Choose from programs like BCA, BBS, BA, MBS, and MA designed to build your career and future skills.',
    ),
    OnBoardingMapper(
      image: 'assets/images/img2.png',
      title: 'Learn with Expert Teachers',
      descp: 'Gain knowledge from highly qualified and experienced faculty dedicated to guiding every student toward success.',
    ),
    OnBoardingMapper(
      image: 'assets/images/img3.png',
      title: 'Modern Campus Experience',
      descp: 'Experience digital classrooms, smart learning, and exciting extracurricular activities in a vibrant campus environment.',
    ),
  ];



  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
   return Scaffold(
     backgroundColor: Colors.white,
     body: SafeArea(
       bottom: false,
       child: Padding(
         padding: EdgeInsets.all(12),
         child:Column(
           children: [
             Align(
               alignment: Alignment.topRight,
                 child: TextButton(onPressed: (){
                   pageController.jumpToPage(onBoarding.length-1);
                 }, child: Text( currentIndex == onBoarding.length - 1 ? "" : "Skip",style: TextStyle(color: Colors.pink,fontSize: 18,fontWeight: FontWeight.w500),))),
             Expanded(
               child: PageView.builder(
                 controller: pageController,
                   onPageChanged: (index)=>setState(() {
                     currentIndex = index;


                   }),
                   itemCount: onBoarding.length,
                   itemBuilder: (context,index)=>Column(children: [

                     SizedBox(height: height*0.05,),
                     SizedBox(
                       height: height*0.35,
                       child: Image.asset(onBoarding[index].image,fit: BoxFit.cover,),
                     ),
                     SizedBox(height: height*0.05,),
                     SizedBox(
                       child: Text(onBoarding[index].title,style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                     ),
                     SizedBox(height: height*0.05,),
                     SizedBox(
                       child: Text(onBoarding[index].descp,textAlign: TextAlign.center,style: TextStyle(color: Colors.black),),
                     )

                   ],)
               ),
             ),
             Align(
               alignment: Alignment.bottomCenter,
               child: Padding(
                 padding: EdgeInsets.symmetric(horizontal: 40),
                 child: Row(
                   
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Row(
                       children: List.generate(onBoarding.length, (index){
                         return AnimatedContainer(
                           duration: Duration(microseconds: 400),
                           margin: EdgeInsets.symmetric(horizontal: 5),
                           width: currentIndex == index ? 20:8,
                           height: 8,
                           decoration: BoxDecoration(
                               color: currentIndex == index ? Colors.blue:Colors.grey,
                             borderRadius: BorderRadius.circular(10)
                           ),



                         );
                       }),
                     ),
                     ElevatedButton(onPressed: nextPage, child: Text(currentIndex == onBoarding.length-1?  'Get Started' : "Next",style: TextStyle(color: Colors.white,fontSize: 16.sp,fontWeight: FontWeight.bold),),
                     style: OutlinedButton.styleFrom(
                       backgroundColor: Colors.blue,
                       shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(12))),

                     ),
                   ]
                 ),
               ),
             )
           ],
         ))


           
         
       ),


   );
  }
}