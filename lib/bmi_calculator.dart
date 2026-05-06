import 'package:flutter/material.dart';

class BmiCalculator extends StatefulWidget {
  const BmiCalculator({super.key});

  @override
  State<BmiCalculator> createState() => _BmiCalculatorState();
}

class _BmiCalculatorState extends State<BmiCalculator> {
  // A TextEditingController is an object that lets us READ what the user types

  // 'final' means the variable can't be reassigned (but we can still call methods on it).
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  String _bmiResult = '';

  void _calculateBMI(){
    
  }


  @override
  Widget build(BuildContext context) {
    // Scaffold is the basic page layout in Material Design. It gives us
    // slots for an AppBar (top), body (middle), floating action button, etc.
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Height (cm)',
                border: OutlineInputBorder(),
                hintText: 'Enter your height in centimeters',
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Weight (kg)',
                border: OutlineInputBorder(),
                hintText: 'Enter your weight in kilograms',
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _calculateBMI, child: Text('Calculate')),
            const SizedBox(height: 24),
            Text(_bmiResult, style: const TextStyle(fontSize:20))
         
          ],
        ),
      ),
    );
  }
}
