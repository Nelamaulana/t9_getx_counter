import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/counter_controller.dart';
import 'views/counter_obx_page.dart';
import 'views/counter_getbuilder_page.dart';

void main() {
  Get.put(CounterController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'T9 GetX Counter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6558C3),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('T9 GetX Counter'),
        backgroundColor: const Color(0xFF6558C3),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Refactor Counter ke GetX',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Get.to(() => CounterObxPage());
              },
              child: const Text('Versi Obx'),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                Get.to(() => CounterGetBuilderPage());
              },
              child: const Text('Versi GetBuilder'),
            ),
          ],
        ),
      ),
    );
  }
}