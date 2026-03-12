import 'package:intl/intl.dart';

class FitnessData {
  final DateTime date;
  double value;

  FitnessData({required this.date, required this.value});

  String get dateString => DateFormat('yyyy-MM-dd').format(date);
}