import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:nod/core/constants/asset_paths.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final List<String> images = [
    AssetPaths.cat1,
    AssetPaths.cat2,
    AssetPaths.cat3,
    AssetPaths.cat4,
    AssetPaths.cat5,
  ];

  Timer? _timer;
  int _currentIndex = 0;

  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    final int seconds = 500;

    stopTimer();

    _timer = Timer.periodic(Duration(milliseconds: seconds), (timer) {
      setState(() {
        int nextIndex;

        do {
          nextIndex = _random.nextInt(images.length);
        } while (images.length > 1 && nextIndex == _currentIndex);

        _currentIndex = nextIndex;
      });
    });
  }

  void stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    stopTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(images[_currentIndex], height: 80, fit: BoxFit.cover),
            Text(
              "Nod",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
