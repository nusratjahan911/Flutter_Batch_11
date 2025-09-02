
///Image, ListView in a Login Page

import 'package:flutter/material.dart';
import 'package:flutter_practiceall/Module_8/class-2(listview).dart';
class Module8Class2 extends StatelessWidget {
  Module8Class2({super.key});
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    TextEditingController phoneController = TextEditingController();
    TextEditingController passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text("Module 8 Class-2"),

      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(
                child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQabvlv3A9IEvy1ELgSLj0oMcZoABvIek6gdQ&s")),
            SizedBox(
              height: 10
            ),
            Image.asset('asset/img_1.png'),
            Text("Login with phone & password in a Form",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
        
        
            Form(
              key: _formkey,
                child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  Text("Phone Number",style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 20
                  ),),
                  TextFormField(
                    keyboardType: TextInputType.phone,
                    controller: phoneController,
                    decoration: InputDecoration(
                      hintText: "Phone Number",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)
                      ),
        
                    ),
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return "Please Enter your phone number";
                      }else if(value.length != 11){
                        return "Please Enter correct phone number";
                      }else{
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: 20),
                  Text("Password",style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 20
                  ),),
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Password",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)
                      ),
                    ),
        
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return "Please Enter your password";
                      }else if(value.length < 6){
                        return "Password must be at least 6 character";
                      }else{
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: 300,
                      child:ElevatedButton(onPressed: (){
                        /// validation check or error show
                        if(_formkey.currentState!.validate()){

                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Listviewp(name:phoneController.text )));





                          //ScaffoldMessenger.of(context).showSnackBar(
                            //SnackBar(content: Text("Login sucessfull"))
                          //);
                        }
        
                      }, child: Text("Login"))
                  ),
        
        
                ],
              ),
            ))
          ],
        ),
      ),
    );
  }
}
