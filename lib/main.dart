import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const EMICalculatorApp());
}

class EMICalculatorApp extends StatelessWidget {
  const EMICalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: Colors.blue.shade900,
          secondary: Colors.orange.shade400,
          background: const Color.fromARGB(255, 6, 0, 61),
          surface: const Color.fromARGB(255, 56, 0, 0),
          onPrimary: Colors.white,
          onSecondary: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.blue.shade900,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color.fromARGB(255, 0, 8, 69),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: BorderSide(color: Colors.blue.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: BorderSide(color: Colors.blue.shade400),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.0),
            borderSide: BorderSide(color: Colors.orange.shade300, width: 2),
          ),
          labelStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          hintStyle: TextStyle(color: Colors.white70),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: MaterialStateProperty.resolveWith((states) {
            // Deep blue when checked, transparent when not checked
            if (states.contains(MaterialState.selected)) {
              return Colors.blue.shade900;
            }
            return Colors.transparent;
          }),
          checkColor: MaterialStateProperty.all(Colors.orange.shade400),
          side: BorderSide.none, // No border or white highlight
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
      home: const EMICalcScreen(),
    );
  }
}

class EMICalcScreen extends StatefulWidget {
  const EMICalcScreen({super.key});
  @override
  State<EMICalcScreen> createState() => _EMICalcScreenState();
}

class _EMICalcScreenState extends State<EMICalcScreen> {
  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController tenureController = TextEditingController();

  double? emi;
  double? totalPayment;
  double? totalInterest;

  final _formKey = GlobalKey<FormState>();

  void calculateEMI() {
    double? principal = double.tryParse(principalController.text);
    double? annualRate = double.tryParse(rateController.text);
    int? tenureYears = int.tryParse(tenureController.text);

    if (principal == null || annualRate == null || tenureYears == null) {
      setState(() {
        emi = null;
        totalPayment = null;
        totalInterest = null;
      });
      return;
    }
    int n = tenureYears * 12;
    double monthlyRate = annualRate / (12 * 100);

    double emiValue =
        (principal * monthlyRate * pow(1 + monthlyRate, n)) /
        (pow(1 + monthlyRate, n) - 1);

    setState(() {
      emi = emiValue;
      totalPayment = emiValue * n;
      totalInterest = (emiValue * n) - principal;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('EMI Calculator'),
        centerTitle: true,
        backgroundColor: colors.primary,
        foregroundColor: Colors.white,
        elevation: 6,
        shadowColor: Colors.blue.shade300.withOpacity(0.3),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Text(
                  "Loan EMI Calculator",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: colors.secondary,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 24),
                Material(
                  elevation: 16,
                  //shadowColor: colors.onPrimary,
                  borderRadius: BorderRadius.circular(16),
                  child: TextFormField(
                    controller: principalController,
                    decoration: const InputDecoration(
                      labelText: "Loan Amount (₹)",
                      prefixIcon: Icon(
                        Icons.currency_rupee,
                        color: Colors.white,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.number,
                    validator: (val) =>
                        val != null && double.tryParse(val) == null
                        ? "Enter a valid amount"
                        : null,
                  ),
                ),
                const SizedBox(height: 16),
                Material(
                  elevation: 16,
                  //shadowColor: colors.onPrimary,
                  borderRadius: BorderRadius.circular(16),
                  child: TextFormField(
                    controller: rateController,
                    decoration: const InputDecoration(
                      labelText: "Annual Interest Rate (%)",
                      prefixIcon: Icon(Icons.percent, color: Colors.white),
                    ),
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.number,
                    validator: (val) =>
                        val != null && double.tryParse(val) == null
                        ? "Enter a valid rate"
                        : null,
                  ),
                ),
                const SizedBox(height: 16),
                Material(
                  elevation: 16,
                  //shadowColor: colors.onPrimary,
                  borderRadius: BorderRadius.circular(16),
                  child: TextFormField(
                    controller: tenureController,
                    decoration: const InputDecoration(
                      labelText: "Tenure (years)",
                      prefixIcon: Icon(
                        Icons.calendar_today,
                        color: Colors.white,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.number,
                    validator: (val) => val != null && int.tryParse(val) == null
                        ? "Enter a valid number"
                        : null,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.secondary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 38,
                      vertical: 13,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0),
                    ),
                    elevation: 10,
                    shadowColor: Colors.orange.shade700,
                  ),
                  child: Text(
                    'Calculate EMI',
                    style: TextStyle(color: colors.onSecondary),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      calculateEMI();
                    }
                  },
                ),
                const SizedBox(height: 28),
                Container(
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: colors.secondary.withOpacity(0.33),
                        blurRadius: 14,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(18),
                  child: emi != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Your EMI is:",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white70,
                              ),
                            ),
                            Text(
                              '₹${emi!.toStringAsFixed(2)} per month',
                              style: TextStyle(
                                fontSize: 26,
                                color: colors.secondary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "Total Payment: ₹${totalPayment!.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "Total Interest: ₹${totalInterest!.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            CheckboxListTile(
                              title: const Text(
                                "Show details",
                                style: TextStyle(color: Colors.white),
                              ),
                              value: true,
                              onChanged: (val) {},
                              controlAffinity: ListTileControlAffinity.leading,
                              tileColor: colors.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ],
                        )
                      : Center(
                          child: Text(
                            "Enter loan details and tap Calculate to see your EMI.",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
