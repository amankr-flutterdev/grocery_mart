import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../payment_controller/payment_controller.dart';
class PaymentScreen extends GetWidget<PaymentController>{
  const PaymentScreen ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        title: Text('Payment options',style: TextStyle(fontSize: 23,fontWeight: FontWeight.bold),),
      ),
    );
  }
}
