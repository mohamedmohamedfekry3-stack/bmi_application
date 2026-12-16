import 'package:flutter/material.dart';
import '../widgets/gender_card.dart';
import '../widgets/number_card.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  bool isMale = true;
  double height = 160;
  int weight = 60;
  int age = 18;

  double calculateBMI() {
    return weight / ((height / 100) * (height / 100));
  }

  void showResult() {
    double bmi = calculateBMI();
    String status;

    if (bmi < 18.5) {
      status = 'Underweight';
    } else if (bmi < 25) {
      status = 'Normal';
    } else if (bmi < 30) {
      status = 'Overweight';
    } else {
      status = 'Obese';
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('BMI Result'),
        content: Text(
          'Your BMI is ${bmi.toStringAsFixed(1)}\nStatus: $status',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ), TextButton(
    onPressed: () => Navigator.pop(context),
    child: const Text('Exit'),
    )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: const Color(0xFF0A0E21),
      appBar: AppBar(
        // title: const Text('BMI Calculator'),
        backgroundColor: const Color(0xFF0A0E21),
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                GenderCard(
                  title: 'MALE',
                  icon: Icons.male,
                  isSelected: isMale,
                  onTap: () => setState(() => isMale = true),
                ),
                GenderCard(
                  title: 'FEMALE',
                  icon: Icons.female,
                  isSelected: !isMale,
                  onTap: () => setState(() => isMale = false),
                ),
              ],
            ),
          ),

          Expanded(
            child: Container(
              margin: const EdgeInsets.all(15),
              decoration: boxStyle(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('HEIGHT', style: TextStyle(color: Colors.white70)),
                  Text(
                    '${height.toInt()} CM',
                    style: const TextStyle(fontSize: 40, color: Colors.white),
                  ),
                  Slider(
                    value: height,
                    min:40,
                    max: 300,
                    activeColor: Colors.pinkAccent,
                    onChanged: (value) => setState(() => height = value),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Row(
              children: [
                NumberCard(
                  title: 'WEIGHT',
                  value: weight,
                  icon1: Icons.remove,
                  icon2: Icons.add,
                  onAdd: () => setState(() => weight++),
                  onSub: () => setState(() => weight--),
                ),
                NumberCard(
                  title: 'AGE',
                  value: age,
                  icon1: Icons.remove,
                  icon2: Icons.add,
                  onAdd: () => setState(() => age++),
                  onSub: () => setState(() => age--),
                ),
              ],
            ),
          ),

          SizedBox(
            width: double.infinity ,
            height: 60,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
              onPressed: showResult,
              child: const Text('CALCULATE', style: TextStyle(fontSize: 20)),
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration boxStyle() {
    return BoxDecoration(
      color: const Color(0xFF1D1F33),
      borderRadius: BorderRadius.circular(15),
    );
  }
}