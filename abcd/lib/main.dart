import 'package:abcd/HomePage.dart';
import 'package:abcd/app_bar.dart';
import 'package:abcd/bottom_nav.dart';
import 'package:abcd/category_drawer.dart';
import 'package:abcd/checkbox.dart';
import 'package:abcd/count.dart';
import 'package:abcd/drawer_1.dart';
import 'package:abcd/form_submit.dart';
import 'package:abcd/provider_1.dart';
import 'package:abcd/switch.dart';
import 'package:get/get.dart';
import 'package:abcd/get_method.dart';
import 'package:abcd/help_drawer.dart';
import 'package:abcd/home_drawer.dart';
import 'package:abcd/log_out.dart';
import 'package:abcd/login_task.dart';
import 'package:abcd/profile.dart';
import 'package:abcd/radio_button.dart';
import 'package:abcd/setting_drawer.dart';
import 'package:abcd/task_drawer1.dart';
import 'package:abcd/task_drawer2.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'api/view_1.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
        apiKey: "AIzaSyBNZR3SyUyYvQLxNJd7Fs8X6uSZ1M0Mnyo",
        appId:"1:18620732072:android:f93e083c403f9ac2c0289d",
      messagingSenderId:"18620732072",
      projectId:"abcd-b6132"
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: form_submit(),
    );
  }
}
