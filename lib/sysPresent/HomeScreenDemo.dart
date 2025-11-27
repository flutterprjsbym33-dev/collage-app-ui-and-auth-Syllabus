import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jmcxprj/Utilities/AppColors.dart';
import 'package:jmcxprj/Utilities/BottomNavigation.dart';
import 'package:jmcxprj/Utilities/utilityBloc/BannerFetchCubit.dart';
import 'package:another_carousel_pro/another_carousel_pro.dart';
import 'package:jmcxprj/sysPresent/BannerClass.dart';
import 'package:jmcxprj/sysPresent/CoursesClass.dart';
import 'package:jmcxprj/sysPresent/ExperitesClass.dart';
import 'package:jmcxprj/sysPresent/ForStudentsClass.dart';


class HomeScreenDemo extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
   return _HomeScreenDemo();
  }


}



class _HomeScreenDemo extends State<HomeScreenDemo>{

   List<String> banner = [];


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<Bannerfetch>().fetchBanner();
  }



  @override
  Widget build(BuildContext context) {

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColor.white,
      bottomNavigationBar:BottomNavigation(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Top Bar Search and Slider
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColor.black,
                      radius: 25,
                      child: Icon(Icons.menu,size: 32,color: AppColor.white,),
                    ),
                    SizedBox(width: 25.w),
                    SizedBox(width: width*0.7,
                        child: TextField(
                      decoration: InputDecoration(
                        contentPadding: REdgeInsets.symmetric(vertical: 10),
                        prefixIcon: Icon(Icons.search),
                        filled: true,
                        fillColor: AppColor.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                        ),
                        hintText: "Search here.."
                      ),
                    ))
          
                  ],
                ),
                SizedBox(height: height*0.01,),
                Banners(),
                SizedBox(height: height*0.012,),
                Text("Courses",style: TextStyle(color: Colors.black,fontSize: 32,fontWeight: FontWeight.bold),),
                SizedBox(height: height*0.01,),
                CoursesClass(),
                SizedBox(height: height*0.01,),
                Text("For Students",style: TextStyle(color: Colors.black,fontSize: 29,fontWeight: FontWeight.bold),),
                SizedBox(height: height*0.01,),
                ForStudentsClass(),
                Text("Experties",style: TextStyle(color: Colors.black,fontSize: 29,fontWeight: FontWeight.bold),),
                SizedBox(height: height*0.01,),
                ExpertiesClass()

          
          
          
              ],
            ),
          ),
        ),
      ),
    );
  }

}