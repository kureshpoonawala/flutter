import 'package:abcd/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class get_1 extends StatefulWidget {
  const get_1({super.key});

  @override
  State<get_1> createState() => _get_1State();
}

class _get_1State extends State<get_1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("GET-X",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
                onPressed: (){

                Get.to(()=>app1());

                  // Navigator.pushReplacement(context, MaterialPageRoute(
                  //     builder: (context)=>app1()));
                },
                child: Text("click me")),
            SizedBox(height: 30,),
            Container(
              height: 100,
              width: 100,
              color: Colors.purpleAccent,
            ),
          ],
        ),
      ),
    );
  }
}
