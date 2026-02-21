import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/tasbeeh_controller.dart';

class CircularCounter extends StatelessWidget {
  const CircularCounter({super.key});

  @override
  Widget build(BuildContext context) {

    final c = Get.find<TasbeehController>();

    return Obx(() {
      final int value = c.current.value;
      return Container(
        height: 260,
        width: 260,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [Colors.black.withOpacity(0.25), Colors.black.withOpacity(0.6)],
            center: Alignment.center,
            radius: 0.9,
          ),
          border: Border.all(color: Colors.white24,  width: c.borderWidth.value,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value.toString(),
                style: const TextStyle(
                  fontSize: 72,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'SubhanAllah',
                style: TextStyle(color: Colors.greenAccent.shade200, fontSize: 16),
              )
            ],
          ),
        ),
      );
    });
  }
}
