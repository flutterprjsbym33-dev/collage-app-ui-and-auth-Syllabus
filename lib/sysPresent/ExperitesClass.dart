import 'package:flutter/cupertino.dart';

class ExpertiesClass extends StatelessWidget {

  List<String> experties = [
    'assets/images/p1.png',
    'assets/images/p2.png',
    'assets/images/p3.png',
    'assets/images/p4.png'
  ];
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return SizedBox(
      height: height*0.25,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: experties.length,
          itemBuilder: (context,index)=>Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(experties[index],fit: BoxFit.cover,),
            ),
          )
      ),
    );
  }

}