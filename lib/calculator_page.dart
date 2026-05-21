import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _angka1Controller = TextEditingController();
  final TextEditingController _angka2Controller = TextEditingController();
  String _hasil = "0";

  void _hitung(String operasi) {
    if (_angka1Controller.text.isEmpty || _angka2Controller.text.isEmpty) {
      setState(() {
        _hasil = "Harap isi kedua angka!";
      });
      return;
    }

    double num1 = double.parse(_angka1Controller.text);
    double num2 = double.parse(_angka2Controller.text);
    double res = 0;

    if (operasi == '+') {
      res = num1 + num2;
    } else if (operasi == '-') {
      res = num1 - num2;
    } else if (operasi == 'x') {
      res = num1 * num2;
    } else if (operasi == '/') {
      if (num2 == 0) {
        setState(() {
          _hasil = "Tidak dapat dibagi dengan nol";
        });
        return;
      }
      res = num1 / num2;
    }

    setState(() {
      _hasil = res % 1 == 0 ? res.toInt().toString() : res.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Sederhana', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.deepPurple, Colors.purpleAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.deepPurple.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('HASIL PERHITUNGAN', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    _hasil,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 35),
            
            TextField(
              controller: _angka1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
                ),
                labelText: 'Masukkan Angka Pertama',
                labelStyle: const TextStyle(color: Colors.deepPurple),
                prefixIcon: const Icon(Icons.looks_one, color: Colors.deepPurple),
              ),
            ),
            const SizedBox(height: 16),
            
            TextField(
              controller: _angka2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
                ),
                labelText: 'Masukkan Angka Kedua',
                labelStyle: const TextStyle(color: Colors.deepPurple),
                prefixIcon: const Icon(Icons.looks_two, color: Colors.deepPurple),
              ),
            ),
            const SizedBox(height: 35),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton('+', () => _hitung('+')),
                _buildActionButton('-', () => _hitung('-')),
                _buildActionButton('x', () => _hitung('x')),
                _buildActionButton('/', () => _hitung('/')),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String symbol, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(20),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      child: Text(symbol, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    );
  }
}