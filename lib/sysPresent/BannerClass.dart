import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jmcxprj/Utilities/utilityBloc/BannerFetchCubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jmcxprj/Utilities/AppColors.dart';
import 'package:jmcxprj/Utilities/BottomNavigation.dart';
import 'package:jmcxprj/Utilities/utilityBloc/BannerFetchCubit.dart';
import 'package:another_carousel_pro/another_carousel_pro.dart';

class Banners extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _Banners();
  }

}

class _Banners extends State<Banners>{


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
    return SizedBox(
        height: height*0.25,
        width: double.infinity,
        child: BlocBuilder<Bannerfetch,List<String>>(
            builder: (context,state) {
              if(state.isEmpty)
              {
                return Center(child: CircularProgressIndicator(),);
              }
              else{
                return ClipRRect(
                  borderRadius: BorderRadius.circular(20)
                  ,
                  child: AnotherCarousel(images: state.map((i)=>Image.network(i,fit: BoxFit.cover,)).toList(),
                    dotSize: 6,
                    indicatorBgPadding: 5,
                    dotColor: Colors.lightGreenAccent,
                    dotBgColor: Colors.transparent,
                    borderRadius: false,),
                );
              }
            }
        ));
  }
}