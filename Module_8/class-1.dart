
///Login, SnackBar, Container


import 'package:flutter/material.dart';
class Module8Class1 extends StatelessWidget {
  const Module8Class1({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController  phoneController = TextEditingController();
    TextEditingController passwordController = TextEditingController();


    return Scaffold(
      appBar: AppBar(
        title: Text("Module-8 Class1"),

      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextField(
              keyboardType: TextInputType.phone,
              controller: phoneController,
              decoration: InputDecoration(
                hintText: 'Enter your number',
                labelText: 'Phone Number',
                prefix: Icon(Icons.phone),
                suffix: Icon(Icons.check),
                hintStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.deepOrangeAccent
                ),
                labelStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.purple
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
              ),
            ),
          ),

          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextField(
              obscureText: true,
              controller: passwordController,
              decoration: InputDecoration(
                hintText: 'Enter your password',
                labelText: 'Password',
                prefix: Icon(Icons.lock),
                suffix: Icon(Icons.remove_red_eye),
                hintStyle: TextStyle(
                    fontSize: 20,
                    color: Colors.deepOrangeAccent
                ),
                labelStyle: TextStyle(
                    fontSize: 20,
                    color: Colors.purple
                ),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                ),
              ),
            ),
          ),

          SizedBox(height: 10),

          SizedBox(
            width: 200,
            height: 40,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.black,
                backgroundColor: Colors.green
              ),
                onPressed: (){
              //print(phoneController.text);
              //print(passwordController.text);

              if(phoneController.text.isEmpty){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Please Enter Your Phone Number"))
                );

              }else if(phoneController.text.length < 11){
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please Enter Correct Phone Number"))
                );
                //print("Please Enter Correct Phone Number");
              } else{
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(phoneController.text))
                );
                //print(phoneController.text);
              }


            }, child: Text("Submit")),
          ),
         SizedBox(height: 10),
         
         ///Clear button
         Card(
           child: SizedBox(
             width: 200,
             height: 40,


             child: ElevatedButton(
               style: ElevatedButton.styleFrom(
                 foregroundColor: Colors.black,
                 backgroundColor:Colors.red,
               ),
                 onPressed: (){
               phoneController.clear();
               passwordController.clear();

             }, child: Text("Clear")),
           ),
         ),
          SizedBox(height: 20),

          Container(
            alignment: Alignment.topCenter,
            height: 50,
            width: 180,
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: Colors.cyan,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                width: 2,
                color: Colors.black
              ),
              boxShadow:[ BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                offset: Offset(10, 10)
              )
           ]
            ),
            child: Text("This is Container..."),
          ),


          SizedBox(height: 10),
          Card(

            child: Text("This is Card....")
          )

        ],
      ),

    );
  }
}
