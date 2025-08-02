import 'package:flutter/material.dart';

class RocketDetailsPage extends StatelessWidget {
  final String name;
  final String image;
  final String height;
  final String mass;
  final String firstFlight;

  const RocketDetailsPage({
    super.key,
    required this.name,
    required this.image,
    required this.height,
    required this.mass,
    required this.firstFlight,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: image.startsWith("http")
                  ? Image.network(image, height: 250, fit: BoxFit.cover)
                  : Image.asset(image, height: 250, fit: BoxFit.cover),
            ),
            const SizedBox(height: 24),

            //
            Center(
              child: Container(
                width: 300,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(0, 0, 0, 0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                child: Table(
                  columnWidths: const {
                    0: FlexColumnWidth(2),
                    1: FlexColumnWidth(3),
                  },
                  children: [
                    _buildTableRow("Height", height),
                    _buildTableRow("Mass", mass),
                    _buildTableRow("First Flight", firstFlight),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TableRow _buildTableRow(String label, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Text(label, style: const TextStyle(color: Colors.white70)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}
