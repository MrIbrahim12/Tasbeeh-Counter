import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';

import '../controller/tasbeeh_controller.dart';
import '../widget/circular_count.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print('Bad Way to Write Code');
    final TasbeehController c = Get.put(TasbeehController());
    final AudioPlayer player = AudioPlayer();

    // Set maximum volume for loud sound
    player.setVolume(0.4);

    // helper to play asset sound
    Future<void> _playTapSound() async {
      try {
        await player.play(AssetSource('assets/sounds/click.mp3').path.split('assets/').last as Source);
      } catch (_) {}
    }

    Future<void> _vibrate() async {
      try {
        if (await Vibration.hasVibrator() ?? false) {
          Vibration.vibrate(duration: 20);
        }
      } catch (_) {}
    }

    // Combined tap action: sound + vibration + increment
    Future<void> _onTapCount() async {
      if (c.soundOn.value) {
        try {
          await player.setVolume(1.0);
          await player.play(AssetSource('sounds/click.mp3'));
        } catch (_) {}
      }
      if (c.vibrationOn.value) {
        if ((await Vibration.hasVibrator()) ?? false) {
          Vibration.vibrate(duration: 18);
        }
      }
      c.increment();
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0E1A2A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu),
        title: const Text("My Tasbeeh"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: c.resetAll,
          )
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              const SizedBox(height: 8),

              // TARGET LABEL
              const Text("TARGET GOAL", style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 12),

              // TARGET BUTTONS
              Obx(() {
                print('Getx Rebuild only this widget');
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _targetButton(c, 100),
                    const SizedBox(width: 10),
                    _targetButton(c, 150),
                    const SizedBox(width: 10),
                    _targetButton(c, 200),
                  ],
                );
              }),

              const SizedBox(height: 30),

              // CIRCULAR COUNTER (big)
              const CircularCounter(),

              const SizedBox(height: 24),

              // Total & Lap
              Obx(() {
                print('Getx Fat Development');
                return  Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _infoCard("TOTAL", c.total.value),
                    _infoCard("LAP", c.lap.value),
                  ],
                );
              }),

              const Spacer(),

              // Bottom controls (sound toggle, big +, vibration toggle)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Wrap sound icon in Obx
                  Obx(() => IconButton(
                    onPressed: c.toggleSound,
                    icon: Icon(
                      c.soundOn.value ? Icons.volume_up : Icons.volume_off,
                      color: Colors.greenAccent,
                      size: 28,
                    ),
                  )),

                  // Big circular + button
                  Obx(() {
                    print('Getx Perfect only this widget');
                    return GestureDetector(
                      onTap: () {
                        _onTapCount();
                        c.toggleBorder();
                      },
                      child: Container(
                        height: 120,
                        width: 160,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: const Color(0xFF122233),
                          border: Border.all(
                            color: Colors.greenAccent,
                            width: c.borderWidth.value,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.6),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                          gradient: const LinearGradient(
                            colors: [Color(0xFF142232), Color(0xFF0E3140)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const Center(
                          child: Icon(Icons.add, size: 44, color: Colors.greenAccent),
                        ),
                      ),
                    );
                  }),

                  // Wrap vibration icon in Obx
                  Obx(() => IconButton(
                    onPressed: c.toggleVibration,
                    icon: Icon(
                      c.vibrationOn.value ? Icons.vibration : Icons.phone_android,
                      color: Colors.greenAccent,
                      size: 28,
                    ),
                  )),
                ],
              ),

              const SizedBox(height: 12),
              const Text("Tap to Count", style: TextStyle(color: Colors.white54)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _targetButton(TasbeehController c, int value) {
    final bool active = c.target.value == value;
    return GestureDetector(
      onTap: () => c.setTarget(value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: active ? Colors.greenAccent.shade400 : Colors.white12,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          value.toString(),
          style: TextStyle(color: active ? Colors.black : Colors.white),
        ),
      ),
    );
  }

  Widget _infoCard(String label, int value) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF12212B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(value.toString(), style: const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold))
        ],
      ),
    );
  }
}
