import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterObxPage extends StatelessWidget {
  CounterObxPage({super.key});

  final CounterController controller = Get.find<CounterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - Obx'),
        backgroundColor: const Color(0xFF6558C3),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Obx(
          () => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Versi GetX - Obx',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                '${controller.counter.value}',
                style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: controller.decrement,
                    child: const Text('-'),
                  ),

                  const SizedBox(width: 20),

                  ElevatedButton(
                    onPressed: controller.increment,
                    child: const Text('+'),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Get.defaultDialog(
                    title: 'Konfirmasi',
                    middleText: 'Yakin reset?',
                    textCancel: 'Tidak',
                    textConfirm: 'Ya',
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                      controller.reset();
                      Get.back();
                    },
                  );
                },
                child: const Text('Reset'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}