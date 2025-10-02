import 'package:flutter/material.dart';

class logout extends StatelessWidget {
  const logout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text("LOGOUT",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text("You have Logout.",style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
          SizedBox(height: 50,),
          Image.asset("images/26700101-logout-icon.jpg"),
        ],
      ),
    );
  }
}
