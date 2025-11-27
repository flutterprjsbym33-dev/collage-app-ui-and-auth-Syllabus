import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jmcxprj/Utilities/AppColors.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class BottomNavigation extends StatelessWidget {


  List<String> btmNavImages = [
    'assets/images/btn_1.png',
    'assets/images/btn_3.png',
    'assets/images/btn_4.png',
    'assets/images/btn_5.png'
  ];


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 4),
      child: Container(
          decoration: BoxDecoration(
              color: AppColor.darkBrown,
              borderRadius: BorderRadius.circular(20)
          ),
          height: height*0.085,
          width: double.infinity,
          child:
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 2),
               child: GNav(

                 rippleColor: Colors.grey.shade700,
                tabBorderRadius: 15,
                gap: 8,
                color: Colors.white,
                activeColor: Colors.white,
                tabBackgroundColor: Colors.grey.shade600,
                onTabChange: (index){

                },


                tabs: [
                  GButton(icon: Icons.home,text: "Home",padding: EdgeInsets.symmetric(horizontal: 5,vertical: 14),),
                  GButton(icon: Icons.book,padding: EdgeInsets.symmetric(horizontal: 5,vertical: 14),text: "Notes",),
                  GButton(icon: Icons.event_note_sharp,padding: EdgeInsets.symmetric(horizontal: 5,vertical: 12),text: "Notices"),
                  GButton(icon: Icons.account_circle,padding: EdgeInsets.symmetric(horizontal: 5,vertical: 12),text: "Profile"),

                ],
                           ),
             ),
          )


    );
  }

}