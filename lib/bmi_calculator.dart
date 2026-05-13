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

  void _clearInput() {
    _heightController.clear();
    _weightController.clear();
    setState(() {
      _bmiResult = '';
    });
  }

  void _calculateBMI() {
    if (_heightController.text.isEmpty || _weightController.text.isEmpty) {
      const SnackBar snackBar = SnackBar(
        content: Text("Please enter both height and weight"),
        duration: Duration(seconds: 2),
      );
      // ScaffoldMessenger is what actually displays the SnackBar on screen.
      // 'of(context)' finds the nearest Scaffold above this widget in the tree.
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      // 'return' exits the function early — we don't want to calculate BMI
      // when the inputs are empty.
      return;
    }

    // Try to convert the text the user typed into a number (double = decimal number).
    // 'double.tryParse' returns the number if it's valid, or 'null' if it can't parse it.
    // The '?' after 'double' means the variable is allowed to be null.

    final double? height = double.tryParse(_heightController.text);
    final double? weight = double.tryParse(_weightController.text);

    if (height != null && weight != null && height > 0 && weight > 0) {
      // BMI formula: weight (kg) divided by height (in meters) squared.

      final double bmi = weight / ((height / 100) * (height / 100));

      // 'setState' tells Flutter "data changed, please rebuild the UI".
      // Anything we change inside setState() will be reflected on screen.
      setState(() {
        // The '${...}' syntax is called "string interpolation" — it inserts a
        // value directly into a string.
        _bmiResult = 'Your BMI is ${bmi.toStringAsFixed(2)}';
      });
    } else {
      setState(() {
        _bmiResult = "Please enter valid height and weight";
      });
    }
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: _calculateBMI, child: Text('Calculate')),
                SizedBox(width: 16),
                OutlinedButton(onPressed: _clearInput, child: Text('Clear')),
              ],
            ),
            const SizedBox(height: 24),
            Text(_bmiResult, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
