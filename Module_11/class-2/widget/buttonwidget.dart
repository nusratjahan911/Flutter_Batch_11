import 'package:flutter/material.dart';
class buttonwidget extends StatelessWidget {
  String text;
  Color ? color;

  var onClick;
   buttonwidget({
    super.key,
    required this.text,
     required this.onClick,
   this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                ),
      
                backgroundColor: color ?? Colors.grey[300]
            ),
            onPressed:onClick, child: Text(text,style: TextStyle( color: Colors.black,fontSize: 35,
            fontWeight: FontWeight.bold
        ),)),
      ),
    );
  }
}