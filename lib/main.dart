import 'dart:math';
import 'package:flutter/material.dart';
 
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DicePage(),
    );
  }
}
 
class DicePage extends StatefulWidget {
  const DicePage({super.key});
 
  @override
  State<DicePage> createState() => _DicePageState();
}
 
class _DicePageState extends State<DicePage> {
  final Random random = Random();
 
  // รูปลูกเต๋าเริ่มต้น
  String activeDice = 'assets/images/dice-1.png';
 
  // ฟังก์ชันทอยลูกเต๋า
  void rollDice() {
    setState(() {
      int number = random.nextInt(6) + 1; // 1–6
      activeDice = 'assets/images/dice-$number.png';
    });
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.blue,
              Colors.green,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                activeDice,
                width: 150,
              ),
              const SizedBox(height: 20),
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                onPressed: rollDice,
                child: const Text(
                  'Roll the Dice',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}