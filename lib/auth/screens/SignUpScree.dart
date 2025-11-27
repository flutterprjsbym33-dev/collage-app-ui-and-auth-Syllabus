import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jmcxprj/NavigatorHelpers/Navigator.dart';
import 'package:jmcxprj/Utilities/SnackBarType.dart';
import 'package:jmcxprj/auth/authcubit/PaaswordIconCubit.dart';
import 'package:jmcxprj/auth/managerblc/AuthEvents.dart';
import 'package:jmcxprj/auth/managerblc/AuthMainBloc.dart';
import 'package:jmcxprj/auth/managerblc/AuthMainState.dart';
import 'package:jmcxprj/auth/screens/LoginScreen.dart';
import 'package:jmcxprj/sysPresent/HomeScreenDemo.dart';


class SignUpScreenn extends StatefulWidget {
  @override
  State<StatefulWidget> createState() =>_SignUpScreenn();

}

class _SignUpScreenn extends State<SignUpScreenn>{

  TextEditingController _fullNmae = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
        resizeToAvoidBottomInset: true, //
      body:
           Container(
             height: double.infinity,
             width: double.infinity,
             decoration: BoxDecoration(
               image: DecorationImage(image: AssetImage("assets/images/bg.png",),
                 alignment: Alignment.topCenter,
                 fit: BoxFit.fitWidth
             ),
             ),
             child: SafeArea(

                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    SizedBox(height: height*0.05,),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10,),
                      child: Align(alignment: Alignment.topLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Create",style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.bold),),
                              Text("Account",style: TextStyle(color: Colors.white,fontSize: 26,fontWeight: FontWeight.bold),),
                            ],
                          )),
                    ),
                    SizedBox(height: height*0.08,),
               
               
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Full Name",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                                SizedBox(height: height*0.01,),
                                customTextField("Enter Full Name", _fullNmae, Icons.account_circle,height,false,context),
                                SizedBox(height: height*0.02,),
                                Text("Email",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                                SizedBox(height: height*0.01,),
                                customTextField("Enter Valid Email", _email, Icons.email,height,false,context),
                                SizedBox(height: height*0.022,),
                                Text("Password",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                                SizedBox(height: height*0.01,),
                                customTextField("Enter Strong Password", _password, Icons.email,height,true,context),

                                SizedBox(height: height*0.05,),
                                Row(
                                  children: [
                                    Expanded(child: Divider(color: Colors.black45,)),
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 8),
                                        child: Text('SignUp With',style: TextStyle(color:Colors.black54,fontSize: 18),)),
                                    Expanded(child: Divider(color: Colors.black45,)),
                                  ],
                                ),
                                SizedBox(height:height*0.025,),
                                Row(children:[
                                  BlocConsumer<AuthMianBloc,AuthMainState>(
                                    listener: (context,state){
                                      if(state is SignInUserWithGoogleSuccessState)
                                        {
                                          ShowSnacBar(context: context, discrip: "Successfully SignIn With Google", type: SnackBarType.Success);
                                          NavHelper.push(context, HomeScreenDemo());
                                        }
                                      if(state is SignInErrorState)
                                      {
                                        ShowSnacBar(context: context, discrip: state.errMsg, type: SnackBarType.Error);
                                      }
                                    },
                                    builder: (context,state) {
                                      if(state is SignInLoadingState)
                                        {
                                          return socialIcon('assets/images/google.png', "Signing........",(){
                                            context.read<AuthMianBloc>().add(GoogleSignIn());
                                          });
                                        }
                                      else{
                                        return socialIcon('assets/images/google.png', "Google",(){
                                          context.read<AuthMianBloc>().add(GoogleSignIn());
                                        });
                                      }
                                    }
                                  ),
                                  SizedBox(width: 15.w,),
                                  BlocConsumer<AuthMianBloc,AuthMainState>(
                                      listener: (context,state){
                                        if(state is SignInUserWithFacebookSuccessState)
                                        {
                                          NavHelper.push(context, HomeScreenDemo());
                                        }
                                        if(state is SignInErrorState)
                                        {
                                          ShowSnacBar(context: context, discrip: state.errMsg, type: SnackBarType.Error);
                                        }
                                      },
                                      builder: (context,state) {
                                        if(state is SignInLoadingState)
                                        {
                                          return socialIcon('assets/images/facebook.png', "Signing........",(){

                                          });
                                        }
                                        else{
                                          return socialIcon('assets/images/facebook.png', "Facebook",(){
                                            context.read<AuthMianBloc>().add(FacebookSignIn());
                                          });
                                        }
                                      }
                                  ),
                          
                                ]),
                                SizedBox(height: height*0.03,),
                               BlocConsumer<AuthMianBloc,AuthMainState>(
                                 listener: (context,state){
                                   if(state is SignInUserWithEmailSuccessState)
                                     {
                                       ShowSnacBar(context: context, discrip: "Successfully SignedIn using Email", type: SnackBarType.Success);
                                       NavHelper.push(context, HomeScreenDemo());
                                     }
                                   if(state is SignInErrorState)
                                     {
                                       ShowSnacBar(context: context, discrip: state.errMsg, type: SnackBarType.Error);
                                     }

                                 },
                                 builder: (context,state) {
                                   if(state is AuthInitialState)
                                     {
                                       return Padding(
                                         padding: EdgeInsets.symmetric(horizontal: 15),
                                         child: Center(
                                           child: GestureDetector(
                                             onTap: (){
                                               context.read<AuthMianBloc>().add(CreateUserWithEmail(fullName: _fullNmae.text, email: _email.text, pass: _password.text));
                                             },
                                             child: Container(
                                                 decoration: BoxDecoration(
                                                     color: Colors.green,
                                                     borderRadius: BorderRadius.circular(10)
                                                 ),
                                                 height: height*0.055,
                                                 width: width*0.8,
                                                 child: Center(
                                                   child: Text("SignUp",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),
                                                   ),
                                                 )),
                                           ),
                                         ),
                                       );
                                     }
                                   if(state is SignInLoadingState)
                                   {
                                     return Padding(
                                       padding: EdgeInsets.symmetric(horizontal: 15),
                                       child: Center(
                                         child: GestureDetector(
                                           child: Container(
                                               decoration: BoxDecoration(
                                                   color: Colors.green,
                                                   borderRadius: BorderRadius.circular(10)
                                               ),
                                               height: height*0.055,
                                               width: width*0.8,
                                               child: Center(
                                                 child: CircularProgressIndicator(),
                                                 ),
                                               )),
                                         ),

                                     );
                                   }
                                   else
                                     {
                                       return Padding(
                                         padding: EdgeInsets.symmetric(horizontal: 15),
                                         child: Center(
                                           child: GestureDetector(
                                             onTap: (){
                                               context.read<AuthMianBloc>().add(CreateUserWithEmail(fullName: _fullNmae.text, email: _email.text, pass: _password.text));
                                             },
                                             child: Container(
                                                 decoration: BoxDecoration(
                                                     color: Colors.green,
                                                     borderRadius: BorderRadius.circular(10)
                                                 ),
                                                 height: height*0.055,
                                                 width: width*0.8,
                                                 child: Center(
                                                   child: Text("SignUp",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),
                                                   ),
                                                 )),
                                           ),
                                         ),
                                       );

                                     }
                                 }
                               ),
                                SizedBox(height: height*0.015,),
                            Center(
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  children: [
                                    WidgetSpan(
                                      child: GestureDetector(
                                        onTap: (){
                                          NavHelper.push(context, HomeScreenDemo());
                                        },
                                        child: Text("Already have an Account? ",style: TextStyle(fontSize: 16.sp,color: Colors.grey),),
                                      ),

                                      style: TextStyle(fontSize: 18, color: Colors.grey,fontWeight: FontWeight.normal),
                                    ),
                                    WidgetSpan(
                                      child: GestureDetector(
                                        onTap: () {
                                          NavHelper.push(context, Loginscreen());
                                        },
                                        child: Text(
                                          "Login",

                                          style: TextStyle(
                                            fontSize: 18,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),




                                   ],
                            ),
                          ),
                        ),
                      ),
               
               
               
               
               
                  ],
                           ),
               ),
             ),

    );

  }
}


Widget customTextField(String hint,TextEditingController controller,IconData icon,double height,bool isPassword,BuildContext context)
{
   final isPassword2 =  context.watch<PaaswordIconCubit>().state;

  return SizedBox(


    child: TextField(
      obscureText: isPassword ? isPassword2 : false,
      controller: controller,
      decoration: InputDecoration(
        suffixIcon: isPassword ? IconButton(onPressed: (){
          context.read<PaaswordIconCubit>().showPassword();
        }, icon: isPassword2 ? Icon(Icons.visibility_off) : Icon(Icons.visibility),) : null ,
        fillColor: Colors.grey.shade100,
        filled: true,
        prefixIcon: Icon(icon),
        label: Text(hint),
        isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.green
          )
        )
      ),
    ),
  );
}

Widget socialIcon(String image,String hint,VoidCallback onTap)
{
  return GestureDetector(
    onTap: onTap,
    child: SizedBox(
      height: 50.h,width: 150.w,
      child: Card(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(image,),
            SizedBox(width: 10.w,),
            Text(hint,style: TextStyle(fontSize: 16,),)

          ],
        ),
      ),
    ),
  );
}