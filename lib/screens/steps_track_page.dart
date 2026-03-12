import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:midproject_bncc/models/fitness_data.dart';

class StepsTrackPage extends StatelessWidget {
  final List<FitnessData> data;
  final VoidCallback onUpdate;

  const StepsTrackPage({super.key, required this.data, required this.onUpdate});

  String _getCategory(double value) {
    if (value < 4000) return "Bad";
    if (value <= 8000) return "Average";
    return "Good";
  }

  Color _getCategoryColor(String cat) {
    if (cat == "Bad") return Colors.red;
    if (cat == "Average") return Colors.orange;
    return Colors.green;
  }

  void _showForm(BuildContext context, {FitnessData? existingData}) {
    final TextEditingController controller = TextEditingController(
      text: existingData != null ? existingData.value.toInt().toString() : "",
    );
    DateTime selectedDate = existingData?.date ?? DateTime.now();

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
            Text(existingData == null ? 'Tambah Langkah' : 'Edit Langkah', 
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Jumlah Langkah'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final double? val = double.tryParse(controller.text);
                if (val == null) return;

                final dateStr = DateFormat('yyyy-MM-dd').format(selectedDate);
                
                if (existingData == null) {
                  // Validasi: Cek apakah tanggal sudah ada
                  bool exists = data.any((e) => e.dateString == dateStr);
                  if (exists) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Data untuk tanggal ini sudah ada!'))
                    );
                    return;
                  }
                  data.add(FitnessData(date: selectedDate, value: val));
                } else {
                  existingData.value = val;
                }
                
                onUpdate();
                Navigator.pop(ctx);
              },
              child: const Text('Simpan'),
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
      appBar: AppBar(title: const Text('Steps Tracker')),
      body: data.isEmpty 
        ? const Center(child: Text('Belum ada data langkah.'))
        : ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
              final category = _getCategory(item.value);
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text('${item.value.toInt()} Steps'),
                  subtitle: Text(item.dateString),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(category).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(category, style: TextStyle(color: _getCategoryColor(category))),
                      ),
                      IconButton(icon: const Icon(Icons.edit, size: 20), onPressed: () => _showForm(context, existingData: item)),
                      IconButton(
                        icon: const Icon(Icons.delete, size: 20, color: Colors.red), 
                        onPressed: () {
                          data.removeAt(index);
                          onUpdate();
                        }
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}