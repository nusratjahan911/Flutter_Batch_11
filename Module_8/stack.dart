import 'package:flutter/material.dart';
class Stackp extends StatelessWidget {
  const Stackp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Stack"),
      ),
      body:SingleChildScrollView(
        child: Column(
          children: [
            Stack(
             children: [
               Container(
                   color: Colors.yellow,
                   height: 200,
                   width: 150,
                 ),
        
               Positioned(
                 bottom: 10,
                 left: 5,
        
                 child: Container(
                   color: Colors.green,
                   height: 150,
                   width: 100,
                 ),
               ),
               Positioned(
                 bottom: 5,
                 right: 10,
                 child: Container(
                   color: Colors.purple,
                   height: 100,
                   width: 50,
                 ),
               ),
             ],
            ),
            SizedBox(height: 20),
            Center(child: Text("Image in a Stack with icon bar",style: TextStyle(fontSize: 20),)),
            SizedBox(height: 10),
            Stack(
              children: [
                CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQsW9VO8ZjV_PUuhFWcA84GfhN5sxa3r2yaFw&s"),
                ),
        
                Positioned(
                  bottom: 20,
                  right: 5,
                  child: Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 20),
            Text("Progress Bar"),
            SizedBox(height: 20),
            Stack(
              children: [
                Container(
                  height: 5,
                    width: double.infinity,
                  color: Colors.grey[300],
                ),
                AnimatedContainer(duration: Duration(seconds: 3),
                  height: 5,
                  width: 200,
                  color: Colors.blue,
                )
              ],
            ),
            SizedBox(height: 20),
            Text("Stack in an image"),
            SizedBox(height: 20),
            Stack(
              children: [
                Image.network("https://i.insider.com/656a081147f9ecb37d891a75?width=700"),
                Positioned(
                  bottom: 20,
                  right: 50,
                  child: Text("Denmark",style: TextStyle(
                      color: Colors.white,fontSize: 30),),
                )
              ],
              
            )
        
          ],
        ),
      ) ,
    );
  }
}
