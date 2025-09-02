import 'package:flutter/material.dart';

class CityCard extends StatelessWidget {
  final img, title, rating;
  const CityCard({
    super.key, required this.img, required this.title, required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 200,
          width: 200,
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(

            children: [
              ClipRRect(
                child: Stack(
                  children: [
                    Image.network(img)
                  ],
                ),
              ),
              Positioned(
                bottom: 12,
                left: 5,
                right: 50,
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20)
                  ),
                  //color: Colors.white,
                  child: Text(rating),
                ),
              )
            ],
          ),
        ),
        Positioned(
          bottom: 20,
          left: 30,
          right: 5,
          child: Row(
            children: [
              Text(title,style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
              ),)
            ],
          ),
        )
      ],
    );
  }
}