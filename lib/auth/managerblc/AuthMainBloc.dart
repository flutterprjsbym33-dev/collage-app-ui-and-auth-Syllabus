import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jmcxprj/auth/managerblc/AuthEvents.dart';
import 'package:jmcxprj/auth/managerblc/AuthMainState.dart';
import 'package:jmcxprj/auth/service/AuthenticationServices.dart';


class AuthMianBloc extends Bloc<AuthMainEvents,AuthMainState>
{
  AuthMianBloc():super(AuthInitialState()){

    on(SignInUSerWithemail);
    on(LoginInUSerWithemail);
    on(googleSignIn);
    on(facebookSIgnin);


  }


  void SignInUSerWithemail(CreateUserWithEmail event,Emitter<AuthMainState> emit)
  {
    try{
      if(event.fullName.isNotEmpty && event.email.isNotEmpty && event.pass.isNotEmpty)
        {
          if(event.fullName.length>6 && RegExp(r'^[a-zA-Z]').hasMatch(event.fullName))
            {
              emit(SignInLoadingState());
              authServices.value.signupUserWithEmail(event.fullName, event.email, event.pass);
              emit(SignInUserWithEmailSuccessState());
            }
          else{
            emit(SignInErrorState(errMsg: "FullName must be 6 characters and email must start with string"));

          }




        }
      else{
        emit(SignInErrorState(errMsg: "All Field Should be Filled"));

      }


    }
    catch(e){
      emit(SignInErrorState(errMsg: e.toString()));
    }

  }


  void LoginInUSerWithemail(LoginUserWithEmail event,Emitter<AuthMainState> emit)
  {
    try{
      emit(SignInLoadingState());
      authServices.value.loginUserWithEmail(event.fullName, event.email, event.pass);
      emit(LoginUserWithEmailSuccessState());

    }
    catch(e){
      emit(SignInErrorState(errMsg: e.toString()));
    }

  }


  void googleSignIn(GoogleSignIn event,Emitter<AuthMainState> emit)async
  {
    try{
      emit(SignInLoadingState());
     await authServices.value.signInWithGoogle();
      emit(SignInUserWithGoogleSuccessState());

    }
    catch(e){
      emit(SignInErrorState(errMsg: e.toString()));
      print("Error Google  ${e.toString()}");
    }

  }

  void facebookSIgnin(FacebookSignIn event,Emitter<AuthMainState> emit)async
  {
    try{
      emit(SignInLoadingState());
   await authServices.value.facebookSignin();
      emit(SignInUserWithFacebookSuccessState());

    }
    catch(e){
      emit(SignInErrorState(errMsg: e.toString()));
    }

  }


  void _resetPassword(ForgotPassword event, Emitter<AuthMainState> emit)
  {
    try{
      emit(SignInLoadingState());
      authServices.value.resetPassword(event.email);
      emit(ResetPasswordSuccessState());

    }catch(e){
      emit(SignInErrorState(errMsg: e.toString()));

    }
  }

}