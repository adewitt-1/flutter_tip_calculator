import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Root of application
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
      ),
      home: const MyHomePage(title: 'CIS 3334 Tip Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Establishing variables and textfields
  final dollarTextField = TextEditingController();
  final tipTextField = TextEditingController();
  double _dollars = 0.0;
  double _tip = 0.0;
  final double _standardTipCalculation = .15;
  final double _excellentTipCalculation = .2;
  // For the switch
  bool _excellentTip = false;

  // Function to calculate tip
  void _calculateTip() {
    setState(() {
      _dollars = double.parse(dollarTextField.text);
      if (_excellentTip) {
        _tip = _dollars * _excellentTipCalculation;
      } else {
        _tip = _dollars * _standardTipCalculation;
      }
      tipTextField.text = _tip.toStringAsFixed(2);
    });
  }

  // Build function
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        // Add padding around the main perimeter:
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[

              // Main Text
              const Text("Tip Calculator:", style: TextStyle(fontSize: 50, color: Colors.blueGrey, fontWeight: FontWeight.bold)),

              // Add spacing between next element
              const SizedBox(height: 80),

              // Bill Text
              const Text("Bill Amount:", style: TextStyle(fontSize: 20, color: Colors.blueGrey, fontWeight: FontWeight.bold)),

              // Add spacing between next element
              const SizedBox(height: 20),

              // Text field to insert total amount of dollars
              TextField(
                controller: dollarTextField,
                // Styling for text field
                decoration: const InputDecoration(
                  // Makes text field look like a box
                  border: OutlineInputBorder(),
                  // Adds text to box when no user input
                  hintText: 'Enter total amount of dollars',
                  // Contrasts color in text box to background color
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              // Add spacing between next element
              const SizedBox(height: 30),

              // Center Left alignment for text
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Great Service?", style: TextStyle(fontSize: 20, color: Colors.blueGrey)),
              ),

              // Center Left alignment for switch
              Align(
                alignment: Alignment.centerLeft,
                child:
                // If switched, change from standard to excellent tip
                Switch(
                  value: _excellentTip,
                  onChanged: (value) {
                    setState(() {
                      _excellentTip = value;
                    });
                  },
                ),
              ),

              // Button to calculate tip
              ElevatedButton(
                onPressed: _calculateTip,
                child: const Text("Calculate Tip"),
                style: ElevatedButton.styleFrom( backgroundColor: Colors.blueGrey, foregroundColor: Colors.white, fixedSize: const Size(200, 50)),
              ),

              // Add spacing between next element
              const SizedBox(height: 175),

              // Tip Text
              Text(
                  "Tip Total:", style: TextStyle(fontSize: 20, color: Colors.blueGrey)
              ),

              // Limit the size of the textField to a set width instead of spanning the screen
              SizedBox(
                width: 200,
                child: TextField(
                  controller: tipTextField,
                  textAlign: TextAlign.center,
                )
              ),
            ],
          ),
        ),
      ),
    );
  }
}