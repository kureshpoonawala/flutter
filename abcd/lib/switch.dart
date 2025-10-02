import 'package:flutter/material.dart';
import 'package:get/get.dart';

class switch_1 extends StatefulWidget {
  const switch_1({super.key});

  @override
  State<switch_1> createState() => _switch_1State();
}

class _switch_1State extends State<switch_1> {

  bool sw = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SWITCH",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white
          ),
            ),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Switch(value: sw, onChanged: (v){
              setState(() {
                sw = v;
                sw == true ? Get.changeTheme(ThemeData.dark()) : Get.changeTheme(ThemeData.light());
              });
            }
            ),
            SizedBox(height: 50,),
            ElevatedButton(onPressed: (){
                    Get.snackbar("LOG-IN:", "you have successfully log-in",
                      backgroundColor: Colors.yellow,
                      snackPosition: SnackPosition.BOTTOM,
                      colorText: Colors.black
                    );
            },
              child: Text("CLICK ME",style: TextStyle(fontSize: 30,color: Colors.deepPurple),
              ),
            ),
            SizedBox(height: 30,),
            ElevatedButton(
              onPressed: (){
                Get.bottomSheet(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    backgroundColor: Colors.greenAccent,
                  Container(
                    height: MediaQuery.of(context).size.height*0.4 ,
                    width: MediaQuery.of(context).size.width*0.8,
                    child: Text("BOTTOM SHEET HAS BEEN ACTIVATED",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.red
                      ),
                    ),
                  ),
                );
              },
              child: Text("Open Sheet"),
            ),
          ],
        ),
      ),
    );
  }
}
