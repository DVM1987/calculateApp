import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/history_item.dart';
import '../providers/calculator_provider.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _firstNumberController = TextEditingController();
  final TextEditingController _secondNumberController = TextEditingController();
  String _result = "0";
  String? _selectedOperation;

  @override
  void dispose() {
    _firstNumberController.dispose();
    _secondNumberController.dispose();
    super.dispose();
  }

  void _calculate() {
    FocusScope.of(context).unfocus(); // Hide keyboard
    double? first = double.tryParse(_firstNumberController.text);
    double? second = double.tryParse(_secondNumberController.text);

    if (first == null || second == null || _selectedOperation == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid numbers and select an operation'),
        ),
      );
      return;
    }

    double res = 0;
    String opSymbol = "";
    switch (_selectedOperation) {
      case 'add':
        res = first + second;
        opSymbol = "+";
        break;
      case 'subtract':
        res = first - second;
        opSymbol = "-";
        break;
      case 'multiply':
        res = first * second;
        opSymbol = "*";
        break;
      case 'divide':
        if (second == 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cannot divide by zero')),
          );
          return;
        }
        res = first / second;
        opSymbol = "/";
        break;
    }

    String resString = res % 1 == 0 ? res.toInt().toString() : res.toString();
    String firstString = first % 1 == 0
        ? first.toInt().toString()
        : first.toString();
    String secondString = second % 1 == 0
        ? second.toInt().toString()
        : second.toString();

    setState(() {
      _result = resString;
    });

    final historyItem = HistoryItem(
      equation: "$firstString $opSymbol $secondString = $resString",
      timestamp: DateTime.now(),
    );

    // Use Provider to add history item
    Provider.of<CalculatorProvider>(
      context,
      listen: false,
    ).addHistoryItem(historyItem);
  }

  void _onOperationSelected(String operation) {
    setState(() {
      _selectedOperation = operation;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CalculatorProvider>(
      builder: (context, provider, child) {
        // Get up to 4 recent items
        final recentHistory = provider.history.take(4).toList();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Input 1
              _buildTextField(_firstNumberController, "Enter first number"),
              const SizedBox(height: 16),
              // Input 2
              _buildTextField(_secondNumberController, "Enter second number"),
              const SizedBox(height: 24),

              // Operations
              Row(
                children: [
                  Expanded(child: _buildOperationButton("+", 'add')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildOperationButton("-", 'subtract')),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildOperationButton("*", 'multiply')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildOperationButton("/", 'divide')),
                ],
              ),
              const SizedBox(height: 24),

              // Calculate Button
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _calculate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF104EC8), // Bright Blue
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Calculate',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Result
              const Text(
                "Result",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  _result,
                  style: const TextStyle(fontSize: 18, color: Colors.white70),
                ),
              ),
              const SizedBox(height: 16),
              const Divider(color: Colors.blue, thickness: 1),
              const SizedBox(height: 16),

              // History Section
              const Text(
                "History",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              if (recentHistory.isEmpty)
                const Text(
                  "No history yet",
                  style: TextStyle(color: Colors.grey),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: recentHistory.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Text(
                        recentHistory[index].equation,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF22252D),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      style: const TextStyle(color: Colors.white),
    );
  }

  Widget _buildOperationButton(String label, String opValue) {
    final isSelected = _selectedOperation == opValue;
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: () => _onOperationSelected(opValue),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected
              ? Colors.blue.withValues(alpha: 0.5)
              : const Color(0xFF22252D),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
