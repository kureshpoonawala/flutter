import 'package:flutter/material.dart';
// import 'package:new_1/app_bar.dart';
// import 'package:new_1/forgot_password.dart';
// import 'package:new_1/sign_up.dart';

class login_1 extends StatelessWidget {
  const login_1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 350,
              width: 480,
              child: Image.asset("images/login_1.webp",
                fit:BoxFit.cover,
              ),
            ),
            Text("Login here",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                child: TextField(
                  decoration: InputDecoration(
                      hintText: "Enter your Email",
                      hintStyle: TextStyle(color: Colors.blue),
                      focusedBorder: InputBorder.none,
                      prefixIcon: Icon(Icons.mail,color: Colors.blueAccent,),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueAccent),
                        borderRadius: BorderRadius.circular(10),
                      )
                  ),
                ),
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Enter your password",
                    hintStyle: TextStyle(color: Colors.blue),
                    focusedBorder: InputBorder.none,
                    prefixIcon: Icon(Icons.lock,color: Colors.blueAccent,),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueAccent),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: (){
                      // Navigator.push(context, MaterialPageRoute(
                      //     builder:(context)=>forgot_1())
                      // );
                    },
                    child: Text("Forget password?",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  child: ElevatedButton(onPressed: (){
                    // Navigator.push(context,
                    //     MaterialPageRoute(builder: (context)=> app_bar(),)
                    // );
                  },
                    child: Text("Login now",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.only(left: 40),
              child: Row(
                children: [
                  Text("Don't have any account?",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                  TextButton(onPressed:(){
                    // Navigator.push(context,
                    //   MaterialPageRoute(builder: (context)=>sign_1()),
                    // );
                  },
                    child: Text("Sign up",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

      ),
    );
  }
}