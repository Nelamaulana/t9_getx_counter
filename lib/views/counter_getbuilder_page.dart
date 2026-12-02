import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterGetBuilderPage extends StatelessWidget {
  CounterGetBuilderPage({super.key});

  final CounterController controller = Get.find<CounterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - GetBuilder'),
        backgroundColor: const Color(0xFF6558C3),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: GetBuilder<CounterController>(
          builder: (controller) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Versi GetX - GetBuilder',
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

                const SizedBox(height: 30),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Text(
                    'Perbedaan: Obx memperbarui UI secara reactive '
                    'ketika nilai .obs berubah, sedangkan GetBuilder '
                    'memperbarui UI setelah controller memanggil update().',
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}