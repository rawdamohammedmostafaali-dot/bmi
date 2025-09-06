import 'package:flutter/material.dart';

class ResultScreens extends StatelessWidget {
  final int weight;
  final int height;

  const ResultScreens({
    super.key,
    required this.weight,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    double finalHeight = height / 100;
    double bmiValue = weight / (finalHeight * finalHeight);
    BmiResult result = bmiText(bmiValue);

    return Scaffold(
      backgroundColor: const Color(0xff0A0E21),
      appBar: AppBar(
        backgroundColor: const Color(0xff1D1E33),
        title: const Text("BMI Calculator", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          color: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your Result",
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0XFF333244),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 50),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    result.text,
                    style: TextStyle(
                      color: result.color,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    bmiValue.toStringAsFixed(2),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    result.description,
                    style: const TextStyle(
                      color: Color(0XFF8B8C9E),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
  BmiResult bmiText(double value) {
    if (value <= 18.4) {
      return BmiResult(
        text: "Underweight",
        description: "You are under the normal weight range. Try to eat more balanced meals.",
        color: Colors.yellow,
      );
    } else if (value > 18.4 && value <= 24.9) {
      return BmiResult(
        text: "Normal",
        description: "You have a normal body weight. Good job!",
        color: Colors.green,
      );
    } else if (value >= 25 && value <= 29.9) {
      return BmiResult(
        text: "Overweight",
        description: "You are above the normal weight range. Consider regular exercise.",
        color: Colors.orange,
      );
    } else {
      return BmiResult(
        text: "Obese",
        description: "Your BMI is very high. Consider consulting a health professional.",
        color: Colors.red,
      );
    }
  }
}
class BmiResult {
  final String text;
  final String description;
  final Color color;

  BmiResult({
    required this.text,
    required this.description,
    required this.color,
  });
}


