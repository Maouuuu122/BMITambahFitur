import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Kalkulator BMI',
      home: KalkulatorScreen(),
    );
  }
}

class KalkulatorScreen extends StatefulWidget {
  const KalkulatorScreen({super.key});

  @override
  State<KalkulatorScreen> createState() => _KalkulatorScreenState();
}

class _KalkulatorScreenState extends State<KalkulatorScreen> {
  final _berat = TextEditingController();
  final _tinggi = TextEditingController();

  double? _hasil;
  String? _keterangan;
  String? _gender;

  void hitungBMI() {
    final double weight = double.tryParse(_berat.text) ?? 0;
    final double height = double.tryParse(_tinggi.text) ?? 0;

    setState(() {
      if (_gender == null) {
        _hasil = null;
        _keterangan = "Pilih jenis kelamin dulu";
        return;
      }

      if (weight > 0 && height > 0) {
        final double heightnM = height / 100;
        final double bmi = weight / (heightnM * heightnM);
        _hasil = bmi;

        if (_gender == "Laki-laki") {
          if (bmi < 18.5) {
            _keterangan = "Kurus (Laki-laki)";
          } else if (bmi < 25) {
            _keterangan = "Ideal (Laki-laki)";
          } else if (bmi < 30) {
            _keterangan = "Gemuk (Laki-laki)";
          } else {
            _keterangan = "Obesitas (Laki-laki)";
          }
        } else if (_gender == "Perempuan") {
          if (bmi < 18.5) {
            _keterangan = "Kurus (Perempuan)";
          } else if (bmi < 24) {
            _keterangan = "Ideal (Perempuan)";
          } else if (bmi < 29) {
            _keterangan = "Gemuk (Perempuan)";
          } else {
            _keterangan = "Obesitas (Perempuan)";
          }
        }
      } else {
        _hasil = null;
        _keterangan = "Cuma Angka Woyy";
      }
    });
  }

  void resetForm() {
    setState(() {
      _berat.clear();
      _tinggi.clear();
      _hasil = null;
      _keterangan = "Masukkan Data";
      _gender = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kalkulator BMI'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Jenis Kelamin
            Row(
              children: [
                Icon(Icons.person),
                SizedBox(width: 10),
                Text("Jenis Kelamin: "),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: RadioListTile(
                    title: Text("Laki-laki"),
                    value: "Laki-laki",
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() {
                        _gender = value;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile(
                    title: Text("Perempuan"),
                    value: "Perempuan",
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() {
                        _gender = value;
                      });
                    },
                  ),
                ),
              ],
            ),
            TextField(
              controller: _berat,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                icon: Icon(Icons.monitor_weight),
                labelText: 'Berat Badan (Kg)',
              ),
            ),
            TextField(
              controller: _tinggi,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                icon: Icon(Icons.height),
                labelText: 'Tinggi Badan (Cm)',
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: hitungBMI,
                  child: Text('Hitung'),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: resetForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  child: Text('Reset'),
                ),
              ],
            ),
            SizedBox(height: 20),
            // Hasil
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 131, 120, 120),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text(
                    _hasil?.toStringAsFixed(1) ?? '--',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    _keterangan ?? "Masukkan Data",
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}