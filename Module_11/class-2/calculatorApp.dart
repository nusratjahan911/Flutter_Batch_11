import 'package:flutter/material.dart';
import 'package:flutter_practiceall/Module_11/class-2/widget/buttonwidget.dart';
class Calculatorapp extends StatefulWidget {
  const Calculatorapp({super.key});

  @override
  State<Calculatorapp> createState() => _CalculatorappState();
}

class _CalculatorappState extends State<Calculatorapp> {
  String _output = '0';
  String _input = '0';
  String _operator = '0';
  double num1 = 0;
  double num2 = 0;
  
  void buttonpress(String value){
    print("initial value: $value");
    setState(() {

      ///Logic

      if(value == 'C'){
        _output = '0';
        _input = '0';
        _operator = '';
         num1 = 0;
         num2 = 0;
      }else if( value == '='){
        num2 = double.parse(_input);
        if(_operator == '+'){
          _output = (num1+num2).toString();
        }else if(_operator == '-'){
          _output = (num1-num2).toString();
        }else if(_operator == 'x'){
          _output = (num1*num2).toString();
        }else if(_operator == '/'){
          _output = num2!=0? (num1/num2).toString(): 'Error' ; ///divided by 0,syntax error
        }else if(_operator == '%'){
          _output = (num1%num2).toString();
        }
      }else if(['+','-','x','/','%'].contains(value)){
        num1 = double.parse(_input);
        _operator = value;
        _input = '';
      }else{
        if(_input == '0'){
          _input = value;
        }else{
          _input += value;
        }
        _output = _input;
      }

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simple Calculator App",style: TextStyle(color: Colors.black,fontSize: 30),),
        backgroundColor: Colors.purple[200],
      ),
      backgroundColor: Colors.purple[100],
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.all(30),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ///for showing input numbers


                    ///Using if-else
                    //if(_operator.isNotEmpty && _input.isNotEmpty)
                      //Text('$num1 $_operator $_input',style: TextStyle(
                      //fontSize: 25,color: Colors.white
                    //),)
                    //else
                      //SizedBox(),

                    ///Using ternary operator
                            /// if.....................................................................................................................///else
                    (_operator.isNotEmpty && _input.isNotEmpty) ? Text('$num1 $_operator $_input', style: TextStyle(fontSize: 25, color: Colors.white),) : SizedBox(),
                  SizedBox(height: 20),

                  Text(
                    _output,
                    style: TextStyle(
                    fontWeight: FontWeight.bold,fontSize: 50,color: Colors.black
                  ),
                  ),
                 ],
                ),
              ),
            ),


            ///Buttons
            Row(
              children: [
                buttonwidget(text: 'C', onClick: ()=>buttonpress('C'),color: Colors.purple),
                buttonwidget(text: '()', onClick: ()=>buttonpress('()'),color: Colors.purple),
                buttonwidget(text: ' %', onClick: ()=>buttonpress('%'),color: Colors.purple),
                buttonwidget(text: ' /', onClick: ()=>buttonpress('/'),color: Colors.purple,),
              ],
            ),
            Row(
              children: [
                buttonwidget(text: ' 7', onClick: () => buttonpress('7')),
                buttonwidget(text: ' 8', onClick: () => buttonpress('8')),
                buttonwidget(text: ' 9', onClick: () => buttonpress('9')),
                buttonwidget(text:  ' x', onClick: () => buttonpress('x'),color: Colors.purple,),
              ],
            ),
            Row(
              children: [
                buttonwidget(text: ' 4', onClick: ()=>buttonpress('4'),),
                buttonwidget(text: ' 5', onClick: ()=>buttonpress('5')),
                buttonwidget(text: ' 6', onClick: ()=>buttonpress('6')),
                buttonwidget(text: ' -', onClick: ()=>buttonpress('-'),color: Colors.purple,),
              ],
            ),
            Row(
              children: [
                buttonwidget(text: ' 1', onClick: ()=>buttonpress('1'),),
                buttonwidget(text: ' 2', onClick: ()=>buttonpress('2')),
                buttonwidget(text: ' 3', onClick: ()=>buttonpress('3')),
                buttonwidget(text: ' +', onClick: ()=>buttonpress('+'),color: Colors.purple,),
              ],
            ),
            Row(
              children: [
                buttonwidget(text: '    0      ', onClick: ()=>buttonpress('0'),),
                buttonwidget(text: '   . ', onClick: ()=>buttonpress('.'),color: Colors.purple),
                buttonwidget(text: ' = ', onClick: ()=>buttonpress('='),color: Colors.purple,),

              ],
            ),







          ],
        ),
      ),
    );
  }
}




