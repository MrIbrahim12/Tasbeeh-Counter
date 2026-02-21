import 'package:get/get.dart';

class TasbeehController extends GetxController {
  /// Reactive state
  final RxInt current = 0.obs;
  final RxInt total = 0.obs;
  final RxInt lap = 0.obs;
  final RxInt target = 33.obs;

  /// Border width reactive
  final RxDouble borderWidth = 3.0.obs;

  /// Sound & vibration flags
  final RxBool soundOn = true.obs;
  final RxBool vibrationOn = true.obs;

  void increment() {
    current.value++;
    total.value++;

    if (current.value >= target.value) {
      lap.value++;
      current.value = 0;
    }
  }

  void resetAll() {
    current.value = 0;
    total.value = 0;
    lap.value = 0;
  }

  void setTarget(int t) {
    target.value = t;
  }

  /// JUST toggle sound
  void toggleSound() {
    soundOn.value = !soundOn.value;
  }

  /// JUST toggle vibration
  void toggleVibration() {
    vibrationOn.value = !vibrationOn.value;
  }

  /// Correct toggleBorder inside controller
  void toggleBorder() {
    borderWidth.value = borderWidth.value == 3.0 ? 6.0 : 3.0;
  }
}
