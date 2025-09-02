import 'package:flutter/material.dart';
class GridviewBuilder extends StatelessWidget {
  const GridviewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("GridView Builder"),
      ),

      body: GridView.builder(
          gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ) ,
        itemCount: 50,
        itemBuilder: (context, index){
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
                  Text(index.toString(),
                    style: TextStyle(fontSize: 25,color: Colors.black),)

                ],
              ),
            );
        },

         
      )
    );
  }
}
