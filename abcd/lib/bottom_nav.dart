import 'package:abcd/HomePage.dart';
import 'package:abcd/profile.dart';
import 'package:abcd/task_drawer2.dart';
import 'package:flutter/material.dart';

class bottom_nav1 extends StatefulWidget {
  const bottom_nav1({super.key});

  @override
  State<bottom_nav1> createState() => _bottom_nav1State();
}

class _bottom_nav1State extends State<bottom_nav1> {

  int selected_index=0;

  List<Widget> screen=[
    home1(),
    profile1()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: Text("WELCOME",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
      ),
      drawer: task_drawer2(),
      bottomNavigationBar: BottomNavigationBar(backgroundColor: Colors.lightBlueAccent,
          items: [
            BottomNavigationBarItem(
              label: "Home",
                icon: Icon(Icons.home,color: Colors.red,),
            ),
            BottomNavigationBarItem(
              label: "Profile",
                icon: Icon(Icons.person,color: Colors.red,),
            ),
          ],
              onTap: (index){
                if(index==0){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>home1()));
                }
                else if(index==1){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>profile1()));
                }
              }
      ),
    );
  }
}
