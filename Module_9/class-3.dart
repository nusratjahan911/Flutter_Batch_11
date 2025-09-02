

import 'package:flutter/material.dart';
import 'package:flutter_practiceall/Module_8/class-1.dart';
import 'package:flutter_practiceall/Module_8/class-2.dart';
class Moule9Class3 extends StatelessWidget {
  const Moule9Class3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Text("Class-3"),
      ),
      body:Center(
        child: Column(
          children: [

            ///pushNamed
            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/');
            }, child: Text("Module8Class1")),
            SizedBox(height: 10),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red),
                onPressed: (){
              Navigator.pushNamed(context, '/class-2');
            }, child: Text("Module8Class2")),
            SizedBox(height: 10),
            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/stack');
            }, child: Text("Stack Page")),
            SizedBox(height: 20),
        
            ///button show as animated or transection
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent
              ),
                onPressed: (){
              Navigator.push(context, PageRouteBuilder(
                ///Page route builder er through te amra custom animation pass korte pari
                /// eta k transection o bola hoy
                pageBuilder: (context,animation, secondaryAnimation) => Module8Class1(),
                transitionsBuilder: (context,animation, secondaryAnimation,child) {
                  const begin = Offset(1.0, 0);///eita kom ba beshi dile side transaction hbe
                  const end = Offset.zero;
                  const curve = Curves.ease;
        
                  var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                  return SlideTransition(position: animation.drive(tween),child: child,);
        
                }
              ));
            }, child: Text("Stack Page as animation")),
            SizedBox(height: 20),
            
            Text("dont run it"),
            ///Push replacement
            ///ager jotogulo route ace sob bad diye dibe
            ElevatedButton(onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Module8Class2()));
            }, child: Text("Push replacement button")),
            SizedBox(height: 20),

            ///text theme also used any single text
            TextField(),
            Text("Headline 1",style: Theme.of(context).textTheme.displayLarge),
        
          ],
        ),
      ),
    );
  }
}
