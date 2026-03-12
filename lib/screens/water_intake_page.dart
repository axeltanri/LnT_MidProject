import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:midproject_bncc/models/fitness_data.dart';

class WaterIntakeScreen extends StatelessWidget {
  final List<FitnessData> data;
  final VoidCallback onUpdate;

  const WaterIntakeScreen({super.key, required this.data, required this.onUpdate});

  String _getCategory(double value) {
    if (value < 1.5) return "Bad";
    if (value <= 2.0) return "Average";
    return "Good";
  }

  Color _getCategoryColor(String cat) {
    if (cat == "Bad") return Colors.red;
    if (cat == "Average") return Colors.orange;
    return Colors.green;
  }

  void _showForm(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 16, right: 16, top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Tambah Minum (Liter)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Jumlah Liter (contoh: 1.5)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final double? val = double.tryParse(controller.text);
                if (val == null) return;

                final dateStr = DateFormat('yyyy-MM-dd').format(selectedDate);
                bool exists = data.any((e) => e.dateString == dateStr);
                
                if (exists) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Data minum hari ini sudah ada!'))
                  );
                  return;
                }

                data.add(FitnessData(date: selectedDate, value: val));
                onUpdate();
                Navigator.pop(ctx);
              },
              child: const Text('Tambah'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Water Intake')),
      body: data.isEmpty 
        ? const Center(child: Text('Belum ada data air minum.'))
        : ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
              final category = _getCategory(item.value);
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: const Icon(Icons.water_drop, color: Colors.blue),
                  title: Text('${item.value.toStringAsFixed(1)} Liter'),
                  subtitle: Text(item.dateString),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(category).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(category, style: TextStyle(color: _getCategoryColor(category))),
                  ),
                ),
              );
            },
          ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(context),
        child: const Icon(Icons.local_drink),
      ),
    );
  }
}