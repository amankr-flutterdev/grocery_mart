import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import '../track_order_controller/track_order_controller.dart';

class TrackOrderScreen extends GetView<TrackOrderController> {
  const TrackOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Track Order"),
      ),

      body: Obx(
            ()=>FlutterMap(

          options: MapOptions(

            initialCenter:
            controller.currentLocation.value,

            initialZoom: 15,

          ),

          children: [

            TileLayer(

              urlTemplate:
              "https://tile.openstreetmap.org/{z}/{x}/{y}.png",

              userAgentPackageName:
              "com.amanmart.grocery_shop",

            ),

            MarkerLayer(

              markers: [

                Marker(

                  point:
                  controller.currentLocation.value,

                  width: 80,

                  height: 80,

                  child: const Icon(

                    Icons.location_pin,

                    size: 50,

                    color: Colors.red,

                  ),

                ),

              ],

            ),

          ],

        ),
      ),

    );
  }
}