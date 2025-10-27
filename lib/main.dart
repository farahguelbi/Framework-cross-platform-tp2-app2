import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Measures Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller = TextEditingController();
  String _result = '';
  String _fromUnit = 'Kilometers';
  String _toUnit = 'Miles';

  final List<String> _units = [
    'Kilometers',
    'Miles',
    'Meters',
    'Feet',
    'Inches',
    'Yards',
    'Centimeters',
    'Millimeters',
    'Nautical Miles'
  ];

  /// Conversion rates relative to 1 meter
  final Map<String, double> _conversionRates = {
    'Kilometers': 1000.0,
    'Miles': 1609.34,
    'Meters': 1.0,
    'Feet': 0.3048,
    'Inches': 0.0254,
    'Yards': 0.9144,
    'Centimeters': 0.01,
    'Millimeters': 0.001,
    'Nautical Miles': 1852.0,
  };

  void _convert() {
    double? input = double.tryParse(_controller.text);
    if (input != null) {
      // Convert from source unit to meters
      double valueInMeters = input * _conversionRates[_fromUnit]!;
      // Convert from meters to target unit
      double convertedValue = valueInMeters / _conversionRates[_toUnit]!;
      setState(() {
        _result =
            '$input $_fromUnit = ${convertedValue.toStringAsFixed(3)} $_toUnit';
      });
    } else {
      setState(() {
        _result = 'Invalid input';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Measures Converter",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: Text(
                "Value",
                style: TextStyle(color: Colors.black, fontSize: 22.0),
              ),
            ),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Enter value'),
            ),
            SizedBox(height: 16.0),
            Center(
              child: Text(
                "From",
                style: TextStyle(color: Colors.black, fontSize: 22.0),
              ),
            ),
            DropdownButton<String>(
              value: _fromUnit,
              items: _units.map((String unit) {
                return DropdownMenuItem<String>(
                  value: unit,
                  child: Text(unit),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _fromUnit = value!;
                });
              },
            ),
            SizedBox(height: 16.0),
            Center(
              child: Text(
                "To",
                style: TextStyle(color: Colors.black, fontSize: 22.0),
              ),
            ),
            DropdownButton<String>(
              value: _toUnit,
              items: _units.map((String unit) {
                return DropdownMenuItem<String>(
                  value: unit,
                  child: Text(unit),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _toUnit = value!;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convert,
              child: Text("Convert"),
            ),
            SizedBox(height: 20),
            Text(
              _result,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}