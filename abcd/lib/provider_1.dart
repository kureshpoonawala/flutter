import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abcd/provider_11.dart';

class provider_1 extends StatefulWidget {
  const provider_1({super.key});

  @override
  State<provider_1> createState() => _provider_1State();
}

class _provider_1State extends State<provider_1> {

  //double op = 1.0;
  provider_11_controller pro_11= Get.put(provider_11_controller());

  @override
  Widget build(BuildContext context) {

    print("build");

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(() => CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue.withOpacity(pro_11.op.toDouble()),
            ),
            ),
            SizedBox(height: 30,),
            Obx(() => Slider(
                value: pro_11.op.toDouble(), onChanged: (v){
                  pro_11.setOpacity(v);
                  /*setState(() {
                    op = v;
                  });*/
            }),
            ),
          ],
        ),
      ),
    );
  }
}
