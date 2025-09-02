import 'package:flutter/material.dart';
import 'package:flutter_practiceall/Module_9/citycard.dart';
class OwnWidget extends StatelessWidget {
  const OwnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  body:Column(
   mainAxisAlignment: MainAxisAlignment.center,
    children: [

      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
        CityCard(img: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHed3N1EpTUjgEe8LZxU_0EqrrEYN4OMtGEw&s',title: 'Greece',rating: '5.0',),
        CityCard(img: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSe_M1Xuy_BwOlgwxwuMfYbM18MjIJ43WXjIA&s',title: 'Spane',rating: '4.0',),
        CityCard(img: 'https://cdn.bunniktours.com.au/public/posts/images/Europe/2023%20-%20Malta%20-%20Mosta%20-%20Priscilla%20Aster%20-%20hero%20image-medium.jpg',title: 'Malta',rating: '3.0',),
        ]
        ),
      ),

    ],
  ) ,
    );
  }
}


