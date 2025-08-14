import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';

class Testpage extends StatelessWidget {
Testpage({super.key});

  final cont1 = TextEditingController();
  final cont2 = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(controller: cont1,),
          TextField(controller: cont2,),
          ElevatedButton(onPressed: () async{
            try{
            final locations = await locationFromAddress(cont1.text);
            print('${locations.first.latitude}: ${locations.first.longitude}');

            final locations2 = await locationFromAddress(cont2.text);
            print('${locations2.first.latitude}: ${locations2.first.longitude}');

            final dist  = Geolocator.distanceBetween(locations.first.latitude, locations.first.longitude, locations2.first.latitude, locations2.first.longitude);
            print('distance = ${dist/1000}');
            }
            catch(e){
              Get.snackbar('error','error getting loc');
            }

          }, child: Text('show'))
        ],
      ),
    );
  }
}