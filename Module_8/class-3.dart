
/// Gridview count

import 'package:flutter/material.dart';

class Module8Class3 extends StatelessWidget {
  const Module8Class3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Grid View"),
      ),

      body: GridView.count(
          crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        children:List.generate(10, (index){
          return Card(
            ///elevation: 50,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20)
            ),
            color: Colors.green,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.phone_android,color: Colors.black,size: 60),
                SizedBox(height: 5),
                Text("cash out",style: TextStyle(fontSize: 25,color: Colors.black),)
                
              ],
            ),
          );

        })
      ),
    );
  }
}
