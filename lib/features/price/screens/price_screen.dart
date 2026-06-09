import 'package:flutter/material.dart';
import '../widgets/price_chart.dart';
import 'package:intl/intl.dart';

class PriceScreen extends StatefulWidget {
  const PriceScreen({super.key});

  @override
  State<PriceScreen> createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  final double currentPrice = 3050.0; // Harga Mei 2026
  final TextEditingController _weightController = TextEditingController();
  double _estimatedIncome = 0.0;

  void _calculateIncome() {
    setState(() {
      double weight = double.tryParse(_weightController.text) ?? 0.0;
      _estimatedIncome = weight * currentPrice;
    });
  }

  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Monitoring Harga TBS 2026'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPriceHeader(context),
            const SizedBox(height: 24),
            const Text(
              'Tren Harga Nasional (2021 - 2026)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
              child: Padding(
                padding: EdgeInsets.fromLTRB(8, 24, 16, 16),
                child: PriceChart(),
              ),
            ),
            const SizedBox(height: 24),
            _buildCalculatorSection(context),
            const SizedBox(height: 24),
            _buildHistoryTable(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2E7D32), Color(0xFF43A047)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Harga Rata-rata Nasional 2026',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 6),
              Text(
                currencyFormatter.format(currentPrice) + ' / kg',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Update: 06 Mei 2026',
                style: TextStyle(color: Colors.white60, fontSize: 11),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.trending_up, color: Colors.greenAccent, size: 20),
                SizedBox(width: 4),
                Text(
                  '+7.4%',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalculatorSection(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.green[50],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.green[100]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.calculate, size: 20, color: Color(0xFF2E7D32)),
                SizedBox(width: 10),
                Text(
                  'Kalkulator Pendapatan (Estimasi)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _weightController,
              decoration: InputDecoration(
                labelText: 'Berat TBS (kg)',
                hintText: 'Contoh: 1500',
                prefixIcon: const Icon(Icons.scale),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                fillColor: Colors.white,
                filled: true,
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) => _calculateIncome(),
            ),
            if (_estimatedIncome > 0) ...[
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Total Estimasi Pendapatan:',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      currencyFormatter.format(_estimatedIncome),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryTable() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Riwayat Harga Tahunan (2022 - 2026)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Table(
            children: [
              _buildTableRow(['Tahun', 'Rata-rata (Rp)', 'Kondisi'], isHeader: true),
              _buildTableRow(['Mei 2026', '3.050', 'Sangat Tinggi']),
              _buildTableRow(['2025', '2.850', 'Meningkat']),
              _buildTableRow(['2024', '2.450', 'Stabil']),
              _buildTableRow(['2023', '2.050', 'Turun']),
              _buildTableRow(['2022', '3.100', 'Puncak']),
            ],
          ),
        ),
      ],
    );
  }

  TableRow _buildTableRow(List<String> cells, {bool isHeader = false}) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeader ? Colors.grey[50] : Colors.transparent,
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),
      children: cells.map((cell) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Text(
            cell,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
              fontSize: 13,
              color: isHeader ? Colors.black87 : Colors.black54,
            ),
          ),
        );
      }).toList(),
    );
  }
}
