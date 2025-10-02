import 'package:flutter/material.dart';

class app1 extends StatelessWidget {
  const app1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text("HomePage",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
            ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Icon(Icons.search,color: Colors.white,),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Icon(Icons.notification_add_outlined,color: Colors.white),
          ),
        ],
      ),
      body: Center(
        child: Text("kuresh poonawala",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
