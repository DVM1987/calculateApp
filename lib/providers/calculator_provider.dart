import 'package:flutter/material.dart';
import '../models/history_item.dart';

class CalculatorProvider extends ChangeNotifier {
  final List<HistoryItem> _history = [];

  List<HistoryItem> get history => List.unmodifiable(_history);

  void addHistoryItem(HistoryItem item) {
    _history.insert(0, item);
    notifyListeners();
  }

  void clearHistory() {
    _history.clear();
    notifyListeners();
  }
}
