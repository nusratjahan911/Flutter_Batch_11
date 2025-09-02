import 'package:flutter/material.dart';
class AllButtonPadding extends StatelessWidget {
  const AllButtonPadding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.grey[300],///opacity check
      backgroundColor: Colors.grey.shade400,///opacity check
      //backgroundColor: Colors.grey.withOpacity(0.7),///opacity range 0.00 to 100
      appBar: AppBar(
        title: Text('Class-2'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ///Button
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black,
                    backgroundColor:Colors.red,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                    )
                  ///
                ),
                onPressed: (){}, child: Text('Submit')),

            ///one button to another button space
            SizedBox(
              height: 18,///for coloumn one button to another button space
              // width: 15 -> row button space er jonno
            ),

            SizedBox(
              height: 50,
              //width: 200,
              width: double.infinity,///complete screen width

              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.black,
                      backgroundColor:Colors.red,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)
                      )
                    ///
                  ),
                  onPressed: (){}, child: Text('Submit')),

            ),

            ///one button to another button space
            SizedBox(
              height: 20,
            ),
            OutlinedButton(onPressed: (){}, child: Text('Outline Button')),
            ///one button to another button space
            SizedBox(
              height: 20,
            ),

            TextButton(onPressed:(){}, child: Text('Text Button',style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 25
            ),)),
            ///one button to another button space
            SizedBox(
              height: 20,
            ),

            Icon(Icons.add_a_photo_sharp,
                size: 50,
                color: Colors.red),

            ///one button to another button space
            SizedBox(
              height: 20,
            ),

            IconButton(onPressed: (){
              print("Alarming...");  ///click button and show this line into terminal
            }, icon: Icon(Icons.access_alarm,color: Colors.black,size: 50,)),

            ///Text type button
            SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: (){
                print("Tap on test"); ///click button and show this line into terminal
              },
              child: Text('This is test text',style: TextStyle(
                fontSize: 50,
              ),),
            ),

            InkWell(
              onTap: (){
                print("On taped inkwell");
              },
              child: Text('This is another test text',style: TextStyle(
                fontSize: 30,
              ),),
            ),

            ///Padding
            Padding(
              //padding: EdgeInsets.all(50),
              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 50),
              //padding: EdgeInsets.only(left: 8,right: 5,top: 10,bottom: 8),

              child: Text('This is padding text',style: TextStyle(
                fontSize: 20,
              ),),
            ),

          ],
        ),
      ),

    );
  }
}
