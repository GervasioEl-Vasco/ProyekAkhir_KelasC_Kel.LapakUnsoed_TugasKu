import 'package:flutter/material.dart';

ThemeData temaTugasKu() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
  );
}

class WidgetRingkasanTugas extends StatelessWidget {
  const WidgetRingkasanTugas({
    required this.selesai,
    required this.total,
    super.key,
  });

  final int selesai;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text('$selesai dari $total tugas selesai'),
      ),
    );
  }
}
