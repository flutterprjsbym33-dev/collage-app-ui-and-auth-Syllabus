import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Bannerfetch extends Cubit<List<String>>
{
  Bannerfetch():super([]);

  List<String> banners = [];

  void fetchBanner() async
  {
    final response = await Supabase.instance.client.storage.from('banners').list();
    print(">>>>>>>>>>>$response");

    final filenames = response.map((i)=>i.name).toList();


    for(var i in filenames)
      {
        final url = Supabase.instance.client.storage.from('banners').getPublicUrl(i);

        banners.add(url);
        emit(banners);
        print(">>>>>>>>>>>$url");
      }


  }
}