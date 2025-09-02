
///Alert

import 'package:flutter/material.dart';
class Module9Class1 extends StatelessWidget {
  const Module9Class1({super.key});

  @override
  Widget build(BuildContext context) {
    void showAlertDialouge(){
     showDialog(context: context, builder: (context)=>AlertDialog(
       title: Text("This is Alert Dialouge"),
       content: Text("are you sure?"),
       actions: [
         TextButton(onPressed: (){
           Navigator.pop(context);
         }, child: Text("Cancel")),
         ElevatedButton(onPressed: (){}, child: Text("Submit"))
         
       ],
     ));
    }

    void showAlertDialougeWithIcon(){
      showDialog(context: context, builder: (context)=>AlertDialog(
        title: Text("Installation Block"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.warning,color: Colors.red,size: 40,),
                SizedBox(width: 5),
                Text("Warning"),
              ],
            ),
            SizedBox(height: 10),
            Text("In literary theory, a text is any object that can be read, whether this object is a work of literature, a street sign, an arrangement of buildings on a city block, or styles of clothing. It is a set of signs that is available to be reconstructed by a reader if sufficient interpretants are available."),
          ],
        ),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("OK"))
        ],
      ) );
    }

    void showSimpleDialouge(){
      showDialog(context: context, builder: (context)=>SimpleDialog(
        title: Text("Simple Dialouge"),
        children: [
          SimpleDialogOption(
            child: Text("Option-1"),
          ),
          SimpleDialogOption(
            child: TextField(),
          ),
        ],
      ));
    }

    void showBottomSheet(){
      showModalBottomSheet(context: context, builder: (context)=>Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Choose Option",style: TextStyle(fontSize: 18),),
            ListTile(
              title: Text("Option-1"),
              onTap: (){},
            ),
            ListTile(
              title: Text("Option-2"),
              onLongPress: (){},
            ),
            ListTile(
              title: Text("Option-3"),
            ),
            SizedBox(
              width: double.infinity,
            child: ElevatedButton(onPressed: (){
              Navigator.pop(context);
            }, child:Text("Submit") ),),
          ],
        ),
      ));

    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Module-9 Class-1"),
      ),
     body: Center(
       child: Column(
         children: [
           ElevatedButton(
             style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
               onPressed: (){
           showAlertDialouge();
           }, child: Text("Alert Dialouge",style: TextStyle(color: Colors.black),)),
           SizedBox(height: 20),
           ElevatedButton(
               style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow),
               onPressed: (){
                 showAlertDialougeWithIcon();
               }, child: Text("Alert Dialouge With Icon",style: TextStyle(color: Colors.black),)),
           SizedBox(height: 20),
           ElevatedButton(
               style: ElevatedButton.styleFrom(backgroundColor: Colors.lightGreen),
               onPressed: (){
                 showSimpleDialouge();
               }, child: Text("Simple Dialouge",style: TextStyle(color: Colors.black),)),
           SizedBox(height: 20),
           ElevatedButton(
               style: ElevatedButton.styleFrom(backgroundColor: Colors.purpleAccent),
               onPressed: (){
                 showBottomSheet();
               }, child: Text("Show Bottom Sheet",style: TextStyle(color: Colors.black),)
           ,)
         ],
       ),
     ),
    );
  }
}
