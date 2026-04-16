import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {

  /*@override
  State<StatefulWidget> createState() {
    return HomePageState();
  }

}

class HomePageState extends State<HomePage>{*/

  int count = 0;

  @override
  Widget build(BuildContext context) {
    print("Build method called!!");
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Center(
        child: StatefulBuilder(builder: (context, sS){
          return Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("$count", style: TextStyle(
                fontSize: 25,
              ),),
              IconButton(onPressed: (){
                sS((){
                  count++;
                });
                print(count);
              }, icon: Icon(Icons.add))
            ],
          );
        }),
      ),
      /*floatingActionButton: FloatingActionButton(
        onPressed: () {

        },
        child: Icon(Icons.add),
      ),*/
    );
  }

  /*SizedBox mWidthSB11({double width = 11}){
    return SizedBox(
      width: width,
    );
  }

  SizedBox mWidthSB21({double width = 21}){
    return SizedBox(
      width: width,
    );
  }

  SizedBox mHeightSB11({double height = 11}){
    return SizedBox(
      height: height,
    );
  }

  SizedBox mHeightSB21({double height = 21}){
    return SizedBox(
      height: height,
    );
  }*/


}
