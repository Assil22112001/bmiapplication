import 'package:flutter/material.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  double height = 170; // سم
  int weight = 60; // كجم
  int age = 26;

  // حساب BMI
  double _calcBmi() {
    final hM = height / 100.0;
    return weight / (hM * hM);
  }

  // فئة ورسالة ولون
  ({String category, String message, Color color}) _bmiInfo(double bmi) {
    if (bmi < 18.5) {
      return (
        category: 'Underweight',
        message: 'You are under the normal body weight. Try to eat more.',
        color: const Color(0xffFFB74D),
      );
    } else if (bmi < 25) {
      return (
        category: 'Normal',
        message: 'You Have a Normal Body Weight, Good Job.',
        color: const Color(0xff2ECC71),
      );
    } else if (bmi < 30) {
      return (
        category: 'Overweight',
        message: 'You are above the normal body weight. Try to exercise more.',
        color: const Color(0xffFFA726),
      );
    } else {
      return (
        category: 'Obese',
        message: 'Your BMI indicates obesity. Consider lifestyle changes.',
        color: const Color(0xffE57373),
      );
    }
  }

  void _goToResult() {
    final bmi = _calcBmi();
    final info = _bmiInfo(bmi);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          bmi: bmi,
          category: info.category,
          message: info.message,
          categoryColor: info.color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 10, title: const Text('BMI Calculator')),
      bottomNavigationBar: GestureDetector(
        onTap: _goToResult,
        child: Container(
          height: 70,
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
          decoration: BoxDecoration(
            color: const Color(0xffE83D67),
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: const Text(
            "Calculate",
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26.0, vertical: 20),
        child: Column(
          children: [
            // gender
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isMale = true),
                    child: Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: isMale
                            ? const Color(0xff3A3D55)
                            : const Color(0xff24263B),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isMale
                              ? const Color(0xffE83D67)
                              : Colors.transparent,
                          width: 3,
                        ),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.male, color: Colors.white, size: 120),
                          Text(
                            "male",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isMale = false),
                    child: Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: !isMale
                            ? const Color(0xff3A3D55)
                            : const Color(0xff24263B),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: !isMale
                              ? const Color(0xffE83D67)
                              : Colors.transparent,
                          width: 3,
                        ),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.female, color: Colors.white, size: 120),
                          Text(
                            "female",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // height
            Container(
              height: 190,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xff24263B),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Height",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: height.toStringAsFixed(0),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const TextSpan(
                          text: " cm",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Slider(
                    activeColor: const Color(0xffE83D67),
                    min: 100,
                    max: 220,
                    value: height,
                    onChanged: (v) => setState(() => height = v),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // weight & age
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 190,
                    decoration: BoxDecoration(
                      color: const Color(0xff24263B),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Weight",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "$weight",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FloatingActionButton(
                              heroTag: "weight-",
                              onPressed: () => setState(
                                () => weight = (weight > 1) ? weight - 1 : 1,
                              ),
                              mini: true,
                              backgroundColor: const Color(0xff4C4F5E),
                              child: const Icon(
                                Icons.remove,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 10),
                            FloatingActionButton(
                              heroTag: "weight+",
                              onPressed: () => setState(() => weight++),
                              mini: true,
                              backgroundColor: const Color(0xff4C4F5E),
                              child: const Icon(Icons.add, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 190,
                    decoration: BoxDecoration(
                      color: const Color(0xff24263B),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Age",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "$age",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FloatingActionButton(
                              heroTag: "age-",
                              onPressed: () =>
                                  setState(() => age = (age > 1) ? age - 1 : 1),
                              mini: true,
                              backgroundColor: const Color(0xff4C4F5E),
                              child: const Icon(
                                Icons.remove,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 10),
                            FloatingActionButton(
                              heroTag: "age+",
                              onPressed: () => setState(() => age++),
                              mini: true,
                              backgroundColor: const Color(0xff4C4F5E),
                              child: const Icon(Icons.add, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
