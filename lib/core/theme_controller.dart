import 'package:get/get.dart';
import 'package:flutter/material.dart';


class ThemeController extends GetxController {


  Rx<ThemeMode> themeMode =
      ThemeMode.light.obs;



  void changeTheme(){

    if(themeMode.value == ThemeMode.light){

      themeMode.value = ThemeMode.dark;

    }else{

      themeMode.value = ThemeMode.light;

    }

  }

}