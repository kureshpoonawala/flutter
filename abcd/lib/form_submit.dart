import 'package:abcd/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class form_submit extends StatelessWidget {

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formkey,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("My home",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white
            ),
          ),
          centerTitle: true,
        ),
        body: Column(
          children: [
            SizedBox(height: 30,),
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                border: Border.all(color: Colors.red, width: 3),
              ),
              child: TextFormField(
                controller: email,
                keyboardType: TextInputType.numberWithOptions(),
                validator: (value){
                  if(value!.isEmpty || value==null){
                    return "Please Enter your Email";
                  }
                  else{
                    return null;
                  }
                },
                decoration: InputDecoration(
                  hintText: "enter here",
                  labelText: "E-mail",
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  prefixIcon: Icon(Icons.person),
                ),
              ),
            ),
            SizedBox(height: 30,),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                border: Border.all(color: Colors.red,width: 3),
              ),
              child: TextFormField(
                controller: password,
                validator: (value){
                  if(value!.isEmpty || value==null){
                      return "Please Enter your Password";
                  }
                  else{
                    return null;
                  }
                },
                decoration: InputDecoration(
                  hintText: "Enter here",
                  labelText: "password",
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  prefixIcon: Icon(Icons.person),
                ),
              ),
            ),
            SizedBox(height: 30,),
            Container(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  minimumSize: Size(300, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: (){
                  if(formkey.currentState!.validate()){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>profile1()));
                  }
                },
                child: Text("SUBMIT",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
