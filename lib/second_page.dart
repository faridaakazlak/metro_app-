
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as List;
    final route = args[0];
    final best = args[1];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 155, 126, 189),
        title: Text('Route'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            if (best != '') Text('Transfer at $best', style: TextStyle(color: Colors.red)),
            ...route.map((station) => Text(station)).toList(),
            
          ],
        ),
      ),
    );
  }
}