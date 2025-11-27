import 'package:flutter_bloc/flutter_bloc.dart';

class PaaswordIconCubit extends Cubit<bool>
{
  PaaswordIconCubit():super(true);

  void showPassword(){
    emit(!state);
  }




}