import 'package:get/get.dart';

class provider_11_controller extends GetxController{

  RxDouble op = 1.0.obs;

  setOpacity(double value){
    op.value = value;
  }
}