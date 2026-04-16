import 'package:flutter/material.dart';

class CalculatorPage extends StatelessWidget {
  TextEditingController no1Controller = TextEditingController();
  TextEditingController no2Controller = TextEditingController();

  String result = "";
  int operatorChoice = 0;
  bool canMakeChoice = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: StatefulBuilder(
          builder: (context, sS) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: no1Controller,
                  onChanged: (value){
                    if(value.isNotEmpty && no2Controller.text.isNotEmpty){
                      canMakeChoice = true;
                    } else {
                      canMakeChoice = false;
                      operatorChoice = 0;
                    }
                    sS((){});
                  },
                  decoration: InputDecoration(
                    labelText: "No 1",
                    hintText: "Enter no 1",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21),
                    ),
                  ),
                ),
                SizedBox(height: 11),
                TextField(
                  controller: no2Controller,
                  onChanged: (value){
                    if(value.isNotEmpty && no1Controller.text.isNotEmpty){
                      canMakeChoice = true;
                    } else {
                      canMakeChoice = false;
                      operatorChoice = 0;
                    }
                    sS((){});
                  },
                  decoration: InputDecoration(
                    labelText: "No 2",
                    hintText: "Enter no 2",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21),
                    ),
                  ),
                ),
                SizedBox(height: 11),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: operatorChoice == 1 ? Colors.amber : Colors.white,
                      ),
                      onPressed: canMakeChoice ? () {
                        operatorChoice = 1;
                        sS((){});
                      } : null,
                      child: Text("+"),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: operatorChoice == 2 ? Colors.amber : Colors.white,
                      ),
                      onPressed: canMakeChoice ? () {
                        operatorChoice = 2;
                        sS((){});
                      } : null,
                      child: Text("-"),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: operatorChoice == 3 ? Colors.amber : Colors.white,
                      ),
                      onPressed: canMakeChoice ? () {
                        operatorChoice = 3;
                        sS((){});
                      } : null,
                      child: Text("*"),
                    ),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: operatorChoice == 4 ? Colors.amber : Colors.white,
                        ),
                        onPressed: canMakeChoice ? () {
                      operatorChoice = 4;
                      sS((){});
                    } : null, child: Text("/")),
                  ],
                ),
                SizedBox(height: 11),
                ElevatedButton(
                  onPressed: operatorChoice > 0 ? () {
                    String value1 = no1Controller.text;
                    String value2 = no2Controller.text;

                    if(value1.isNotEmpty && value2.isNotEmpty){
                      num no1 = num.parse(value1);
                      num no2 = num.parse(value2);

                      sS(() {
                        if (operatorChoice == 1) {
                          num sum = no1 + no2;
                          result = "The Sum of $no1 and $no2 is $sum";
                        } else if (operatorChoice == 2) {
                          num sub = no1 - no2;
                          result = "The Difference b/w $no1 and $no2 is $sub";
                        } else if (operatorChoice == 3) {
                          num product = no1 * no2;
                          result = "The Product of $no1 and $no2 is $product";
                        } else if (operatorChoice == 4) {
                          num qoutient = no1 / no2;
                          result =
                          "The Division of $no1 by $no2 is ${qoutient.toStringAsFixed(3)}";
                        } else {
                          result = "Invalid Choice";
                        }
                      });
                    } else {
                      sS(() {
                        result = "Please Enter Values";
                      });
                    }


                  } : null,
                  child: Text("Calculate"),
                ),
                operatorChoice>0 ? Text(result) : Container(),
              ],
            );
          },
        ),
      ),
    );
  }
}
