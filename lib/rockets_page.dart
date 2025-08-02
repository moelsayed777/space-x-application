import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'models/rocket_model.dart';
import 'rocket_details_page.dart';

class RocketsPage extends StatefulWidget {
  const RocketsPage({super.key});

  @override
  State<RocketsPage> createState() => _RocketsPageState();
}

class _RocketsPageState extends State<RocketsPage> {
  late Future<List<Rocket>> futureRockets;

  @override
  void initState() {
    super.initState();
    futureRockets = fetchRockets();
  }

  Future<List<Rocket>> fetchRockets() async {
    final dio = Dio();
    final response = await dio.get('https://api.spacexdata.com/v4/rockets');
    final List data = response.data;
    return data.map((json) => Rocket.fromJson(json)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Rockets"), centerTitle: true),
      body: FutureBuilder<List<Rocket>>(
        future: futureRockets,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Failed to load rockets'),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        futureRockets = fetchRockets();
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No rockets found.'));
          }

          final rockets = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: rockets.length,
            itemBuilder: (context, index) {
              final rocket = rockets[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RocketDetailsPage(
                        name: rocket.name,
                        image: rocket.image ?? 'assets/images/rocket.jpg',
                        height: rocket.height,
                        mass: rocket.mass,
                        firstFlight: rocket.firstFlight,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: rocket.image != null
                            ? Image.network(rocket.image!, height: 200, fit: BoxFit.cover)
                            : Image.asset('assets/images/rocket.jpg', height: 200),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        rocket.name,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: 300,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Table(
                          columnWidths: const {
                            0: FlexColumnWidth(2),
                            1: FlexColumnWidth(3),
                          },
                          children: [
                            _buildTableRow('Height', rocket.height),
                            _buildTableRow('Mass', rocket.mass),
                            _buildTableRow('First Flight', rocket.firstFlight),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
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
