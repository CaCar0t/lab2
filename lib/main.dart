import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _weightCtrl = TextEditingController();
  final _heightCtrl = TextEditingController();

  double _bmi = 0;
  String _result = '';

  void _calculate() {
    final weight = double.parse(_weightCtrl.text);
    final heightcm = double.parse(_heightCtrl.text);

    final heightm = heightcm / 100;
    final bmi = weight / (heightm * heightm);

    String result;

    if (bmi < 18.5) {
      result = 'ผอม';
    } else if (bmi < 23) {
      result = ' ปกติ';
    } else if (bmi < 25) {
      result = 'ท้วม';
    } else {
      result = 'อ้วน';
    }
    setState(() {
      _bmi = bmi;
      _result = result;
    });
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณค่า BMI')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _weightCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'น้ำหนัก (กิโลกรัม)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _heightCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ส่วนสูง (ซม.)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _calculate, child: const Text('คำนวณ')),
            const SizedBox(height: 24),
            Text(
              'ค่า BMI : ${_bmi.toStringAsFixed(1)}',
              style: const TextStyle(fontSize: 28),
            ),
            Text('ผลลัพธ์ : $_result', style: const TextStyle(fontSize: 28)),
          ],
        ),
      ),
    );
  }
}
