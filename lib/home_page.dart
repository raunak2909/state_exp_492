import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {
    return HomePageState();
  }

}

class HomePageState extends State<HomePage>{

  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Center(
        child: Text("$count", style: TextStyle(
          fontSize: 25,
        ),),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          setState((){
            count++;
          });
          print(count);
        },
        child: Icon(Icons.add),
      ),
    );
  }

}
