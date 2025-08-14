// new example bulb page

import 'dart:async';

import 'package:flutter/material.dart';

class BulbPage extends StatefulWidget {
  const BulbPage({super.key});

  @override
  State<BulbPage> createState() => _BulbPageState();
}

class _BulbPageState extends State<BulbPage> {
  // =================================================
  // 1
  String bulbStatus = "ON";
  // 2
  bool isOn = true;
  // 5
  bool isBlinking = false;
  Timer? timer;
  // 3
  void turnOff() {
    if (isOn) {
      setState(() {
        bulbStatus = "OFF";
        isOn = false;
      });
    }
  }

  // 4
  void turnOn() {
    if (!isOn) {
      setState(() {
        bulbStatus = "ON";
        isOn = true;
      });
    }
  }

  // 6 blinking function
  void blinkBulb() {
    if (isBlinking) {
      // Stop blinking
      timer?.cancel();
      setState(() {
        isBlinking = false;
        bulbStatus = "ON"; // Reset to ON when stopping blinking
        isOn = true; // Ensure bulb is ON when blinking stops
      });
    } else {
      // Start blinking
      isBlinking = true;
      timer = Timer.periodic(Duration(microseconds: 500), (Timer t) {
        setState(() {
          isOn = !isOn; // Toggle the bulb state
          bulbStatus = isOn ? "ON" : "OFF"; // Update status text
        });
      });
    }
  }

  // 7 dispose method
  @override
  void dispose() {
    // Cancel the timer if it's running
    if (timer != null) {
      timer!.cancel();
    }
    super.dispose();
  }

  // ================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.amber,
      appBar: AppBar(title: Text("Bulb Page")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //Center()
          Center(
            child: Image.asset(
              isOn ? 'assets/on.jpg' : 'assets/off.jpg',
              height: 300,
              width: 300,
            ),
          ),
          // SizedBox()
          SizedBox(height: 50),
          // Text()
          Center(child: Text("Bulb Status : $bulbStatus")),
          SizedBox(height: 50),
          // Text()
          Center(child: Text("Blinking Status : ${isBlinking ? "ON" : "OFF"}")),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // off
          FloatingActionButton(
            onPressed: () {
              turnOff();
            },
            child: Icon(Icons.power_off),
          ),
          SizedBox(height: 10),
          // on
          FloatingActionButton(
            onPressed: () {
              turnOn();
            },
            child: Icon(Icons.power),
          ),
          // on
          SizedBox(height: 10),
          // blinking
          FloatingActionButton(
            onPressed: () {
              //turnOn();
              blinkBulb();
            },
            child: isBlinking ? Icon(Icons.stop) : Icon(Icons.play_arrow),
          ),
        ],
      ),
    );
  }
}
