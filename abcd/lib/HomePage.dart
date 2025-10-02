import 'package:abcd/profile.dart';
import 'package:flutter/material.dart';

class home1 extends StatelessWidget {
  const home1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("HOMEPAGE",
          style: TextStyle(
            fontWeight: FontWeight.bold,
                fontSize: 30,
            color: Colors.white
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Center(
            child: Text("This is my homepage.",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
                ),
          ),
          SizedBox(height: 10,),
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>profile1()));
          },
              child:Text("profile",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
          ),
        ],
      ),
    );
  }
}
