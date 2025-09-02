import 'package:flutter/material.dart';


class CounterApp extends StatefulWidget {
   CounterApp({super.key}){                //////Life cycle steps
    print("Step-1: Constructor");  ///step-1: Calling constructor
  }

  @override
  State<CounterApp> createState() {
     print("Step-2: Create State");///Step-2: Create State()
     return _CounterAppState();

  }
}
class _CounterAppState extends State<CounterApp> {
  int number = 0;

  @override
  void initState() {
    super.initState();
    print("Step-3: Initial State");///Step-3: Initial state()
    }

  @override
  void deactivated() {
    print("Step-4: Deactivated");///Step-4
    super.deactivate();
  }

  @override
  void dispose() {
    print("Step-4: Deactivated");

    ///Step-5
    super.dispose();
  }



  @override
  Widget build(BuildContext context)  {
    return Scaffold(
      appBar: AppBar(
        title: Text("Module-11 Class-1"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Counter App....",style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold),),
          Text(number.toString(),style: TextStyle(fontSize: 100,fontWeight: FontWeight.bold,color: Colors.purpleAccent),),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                  onPressed: (){
                    setState(() {
                      number ++;
                      print(number);
                    });

                  }, child: Text('+',style: TextStyle(
                fontSize: 35,
              ),)),
              ElevatedButton(onPressed: (){
                setState(() {
                  number --;
                  print(number);
                });
              }, child: Text('-',style: TextStyle(
                fontSize: 35
              ),))
            ],
          )
        ],
      ),
    );
  }
}
