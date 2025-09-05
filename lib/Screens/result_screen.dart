import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final weight;
  final height;
  const ResultScreen({super.key, required this.weight, required this.height});

  @override
  Widget build(BuildContext context) {
    double finalheight = height / 100;
    double bmiValue = weight / (finalheight * finalheight);

    return Scaffold(
      bottomNavigationBar: Container(
        height: 100,
        width: 360,
        color: Color(0xffE83D67),
        alignment: Alignment.center,
        child: Text(
          "Re-Calculate",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      appBar: AppBar(
        title: Text("BMI Calculator"),
        iconTheme: IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your Result :",
              //textAlign: TextAlign.left,
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.w700,
              ),
            ),
            Container(
              height: 503,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xff333244),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    bmiResult(bmiValue).text,
                    style: TextStyle(
                      color: bmiResult(bmiValue).color,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    bmiValue.toStringAsFixed(2),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    bmiResult(bmiValue).description,
                    style: TextStyle(color: Colors.white, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

BmiResult bmiResult(double value) {
  if (value <= 18.4) {
    return BmiResult(
      text: "Underweight",
      description: "You are underweight. Try to maintain a balanced diet.",
      color: Colors.yellow,
    );
  } else if (value > 18.4 && value <= 24.9) {
    return BmiResult(
      text: "Normal",
      description: "Your weight is normal. Keep up the healthy lifestyle!",
      color: Colors.green,
    );
  } else if (value >= 25 && value < 39.9) {
    return BmiResult(
      text: "Overweight",
      description:
          "You are overweight. Consider regular exercise and a healthy diet.",
      color: Colors.deepOrange,
    );
  } else {
    return BmiResult(
      text: "Obese",
      description:
          "You are obese. It’s important to adopt a healthier routine.",
      color: Colors.red,
    );
  }
}

class BmiResult {
  String text;
  String description;
  Color color;

  BmiResult({
    required this.text,
    required this.description,
    required this.color,
  });
}
