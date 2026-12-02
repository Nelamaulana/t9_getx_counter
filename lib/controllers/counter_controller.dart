import 'package:get/get.dart';

class CounterController extends GetxController {
  // Reactive variable untuk versi Obx
  var counter = 0.obs;

  // Menambah counter
  void increment() {
    counter++;

    // Snackbar muncul setiap kelipatan 10
    if (counter.value > 0 && counter.value % 10 == 0) {
      Get.snackbar(
        'Selamat! 🎉',
        'Counter mencapai ${counter.value}',
        snackPosition: SnackPosition.TOP,
      );
    }

    // Update untuk GetBuilder
    update();
  }

  // Mengurangi counter
  void decrement() {
    if (counter.value > 0) {
      counter--;
      update();
    }
  }

  // Reset counter
  void reset() {
    counter.value = 0;
    update();
  }
}