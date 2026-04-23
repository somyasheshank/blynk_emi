import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.green)),
      home: const EmiScreen(),
    );
  }
}

class EmiScreen extends StatefulWidget {
  const EmiScreen({super.key});

  @override
  State<EmiScreen> createState() => _EmiScreenState();
}

class _EmiScreenState extends State<EmiScreen> {
  
  final TextEditingController _principalController = TextEditingController();
  final TextEditingController _interestController = TextEditingController();
  final TextEditingController _tenureController = TextEditingController();
  double _emiResult = 0.0; // This is where we will store the final answer
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading:  Icon(Icons.eco_outlined), // The Blynk "Nature" symbol
          title: const Text(
            'Blynk Pure', 
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)
          ),
          centerTitle: true,
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          elevation: 4, // Adds a slight shadow for depth
        ),      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Enter Loan Details', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            // 1. Loan Amount Box
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TextField(
                controller: _principalController,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Loan Amount (₹)',
                  prefixIcon: Icon(Icons.account_balance_wallet_outlined, color: Colors.green),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // 2. Interest Rate Box
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TextField(
                controller: _interestController,
                textInputAction: TextInputAction.next,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Interest Rate (%)',
                  hintText: 'e.g. 10.5',
                  prefixIcon: Icon(Icons.percent_outlined, color: Colors.green),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // 3. Tenure Box
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TextField(
                controller: _tenureController,
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Tenure (Years)',
                  hintText: 'e.g. 5',
                  prefixIcon: Icon(Icons.calendar_today_outlined, color: Colors.green),
                ),
              ),
            ),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            ),
            onPressed: () {
              FocusScope.of(context).unfocus();
              // 1. Get the values from controllers
              double p = double.tryParse(_principalController.text) ?? 0;
              double r = double.tryParse(_interestController.text) ?? 0;
              double t = double.tryParse(_tenureController.text) ?? 0;

              // 2. The EMI Formula: [P x R x (1+R)^N] / [(1+R)^N-1]
              // Note: r is monthly interest (Annual / 12 / 100)
              double monthlyInterest = r / 12 / 100;
              int numberOfMonths = (t * 12).toInt();

              if (p > 0 && r > 0 && t > 0) {
                double emi = (p * monthlyInterest * math.pow(1 + monthlyInterest, numberOfMonths)) /
                    (math.pow(1 + monthlyInterest, numberOfMonths) - 1);

                // 3. Tell the app to refresh with the new result
                setState(() {
                  _emiResult = emi;
                });
              }
              else {
              // Show a "Blynk" styled message if fields are empty
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Please enter all details to see your EMI"),
                  backgroundColor: Colors.green,
                ),
              );
            }
            },
            child: const Text('Calculate EMI', style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 30),
            // This replaces the old 'Text(_emiResult == 0 ? ...)' block
_emiResult == 0 
  ? const SizedBox() // Show nothing if no calculation yet
  : Container(
      margin: const EdgeInsets.only(top: 30),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.green.shade50, // A soft, fresh green
        borderRadius: BorderRadius.circular(20), // Rounded "Organic" corners
        border: Border.all(color: Colors.green.shade200, width: 1),
      ),
      child: Column(
        children: [
                  Text(
                    "ESTIMATED MONTHLY PAYMENT",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade700,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "₹${_emiResult.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      color: Colors.green,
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