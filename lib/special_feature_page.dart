import 'package:flutter/material.dart';

class SpecialFeaturePage extends StatefulWidget {
  const SpecialFeaturePage({super.key});

  @override
  State<SpecialFeaturePage> createState() => _SpecialFeaturePageState();
}

class _SpecialFeaturePageState extends State<SpecialFeaturePage> {
  final TextEditingController inputController = TextEditingController();
  String fromUnit = 'Meters';
  String toUnit = 'Kilometers';
  double result = 0.0;

  // Available units grouped by type
  final List<String> units = [
    'Meters',
    'Kilometers',
    'Centimeters',
    'Millimeters',
    'Grams',
    'Kilograms',
    'Celsius',
    'Fahrenheit',
  ];

  // Conversion logic
  void convertUnit() {
    double value = double.tryParse(inputController.text) ?? 0;

    setState(() {
      if (fromUnit == toUnit) {
        result = value;
        return;
      }

      // Length conversions
      const lengthFactors = {
        'Meters': 1.0,
        'Kilometers': 1000.0,
        'Centimeters': 0.01,
        'Millimeters': 0.001,
      };

      // Weight conversions
      const weightFactors = {'Grams': 1.0, 'Kilograms': 1000.0};

      // Length conversions
      if (lengthFactors.containsKey(fromUnit) &&
          lengthFactors.containsKey(toUnit)) {
        result = value * (lengthFactors[fromUnit]! / lengthFactors[toUnit]!);
      }
      // Weight conversions
      else if (weightFactors.containsKey(fromUnit) &&
          weightFactors.containsKey(toUnit)) {
        result = value * (weightFactors[fromUnit]! / weightFactors[toUnit]!);
      }
      // Temperature conversions
      else if (fromUnit == 'Celsius' && toUnit == 'Fahrenheit') {
        result = (value * 9 / 5) + 32;
      } else if (fromUnit == 'Fahrenheit' && toUnit == 'Celsius') {
        result = (value - 32) * 5 / 9;
      }
      // Invalid combinations (e.g., Celsius → Meters)
      else {
        result = 0;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "⚠️ Invalid conversion between unrelated units!",
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD3E7DF),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 40, 224, 169),
        title: const Text(
          'Special Feature - Unit Converter',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Convert between common units',
              style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.w800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Input Field
            TextField(
              controller: inputController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter value",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Unit Dropdowns
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: fromUnit,
                    decoration: const InputDecoration(
                      labelText: "From",
                      border: OutlineInputBorder(),
                    ),
                    items: units
                        .map(
                          (unit) =>
                              DropdownMenuItem(value: unit, child: Text(unit)),
                        )
                        .toList(),
                    onChanged: (value) => setState(() => fromUnit = value!),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: toUnit,
                    decoration: const InputDecoration(
                      labelText: "To",
                      border: OutlineInputBorder(),
                    ),
                    items: units
                        .map(
                          (unit) =>
                              DropdownMenuItem(value: unit, child: Text(unit)),
                        )
                        .toList(),
                    onChanged: (value) => setState(() => toUnit = value!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Convert Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 40, 224, 169),
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: convertUnit,
              child: const Text(
                "Convert",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),

            const SizedBox(height: 30),

            // Result Display
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(2, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    "Result",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 40, 224, 169),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    result.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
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
