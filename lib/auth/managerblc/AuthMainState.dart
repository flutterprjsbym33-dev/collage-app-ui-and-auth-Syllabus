abstract class AuthMainState{}

class AuthInitialState extends AuthMainState{}

class SignInLoadingState extends AuthMainState{

}
class SignInUserWithEmailSuccessState extends AuthMainState{}
class SignInUserWithEmailErrorState extends AuthMainState{}
class LoginUserWithEmailSuccessState extends AuthMainState{}
class LoginUserWithEmailErrorState extends AuthMainState{}
class SignInUserWithGoogleSuccessState extends AuthMainState{}
class SignInUserWithGoogleErrorState extends AuthMainState{}
class SignInUserWithFacebookSuccessState extends AuthMainState{}
class SignInUserWithFacebookErrorState extends AuthMainState{}
class SignOutSuccessState  extends AuthMainState{}
class SignInErrorState extends AuthMainState{
  String errMsg;
  SignInErrorState({required this.errMsg});
}

class ResetPasswordSuccessState extends AuthMainState{}

