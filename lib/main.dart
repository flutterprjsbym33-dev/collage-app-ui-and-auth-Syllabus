import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jmcxprj/Utilities/ApiConst.dart';
import 'package:jmcxprj/Utilities/utilityBloc/BannerFetchCubit.dart';
import 'package:jmcxprj/auth/authcubit/PaaswordIconCubit.dart';
import 'package:jmcxprj/auth/managerblc/AuthMainBloc.dart';
import 'package:jmcxprj/firebase_options.dart';
import 'package:jmcxprj/sysPresent/OnBoardingScreens.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.delayed(const Duration(seconds: 4));
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Supabase.initialize(url: ApiConst.url, anonKey: ApiConst.anon);


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return  MultiBlocProvider(
      providers: [
        BlocProvider(create:(_)=>AuthMianBloc()),
        BlocProvider(create:(_)=>PaaswordIconCubit()),
        BlocProvider(create:(_)=>Bannerfetch()),




      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_,_)=>
         MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(

            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: OnBoardingScreens()
        ),
      ),
    );
  }
}
