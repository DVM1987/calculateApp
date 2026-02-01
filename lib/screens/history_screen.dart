import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  int? _selectedHistoryIndex;

  @override
  Widget build(BuildContext context) {
    return Consumer<CalculatorProvider>(
      builder: (context, provider, child) {
        final history = provider.history;

        // Reset selection if history is cleared
        if (history.isEmpty && _selectedHistoryIndex != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() {
                _selectedHistoryIndex = null;
              });
            }
          });
        }

        if (history.isEmpty) {
          return const Center(
            child: Text(
              "No history yet",
              style: TextStyle(color: Colors.white54, fontSize: 18),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
          itemCount: history.length,
          itemBuilder: (context, index) {
            final item = history[index];
            final isSelected = index == _selectedHistoryIndex;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedHistoryIndex = index;
                });
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 24),
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: isSelected
                    ? BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFF2563EB), // Blue border
                          width: 1.5,
                        ),
                      )
                    : null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.equation,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('dd/MM/yyyy h:mm a').format(item.timestamp),
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
