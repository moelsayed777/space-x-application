import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class UpcomingLaunchesPage extends StatefulWidget {
  const UpcomingLaunchesPage({super.key});

  @override
  State<UpcomingLaunchesPage> createState() => _UpcomingLaunchesPageState();
}

class _UpcomingLaunchesPageState extends State<UpcomingLaunchesPage> {
  late Future<List<dynamic>> futureLaunches;

  @override
  void initState() {
    super.initState();
    futureLaunches = fetchUpcomingLaunches();
  }

  Future<List<dynamic>> fetchUpcomingLaunches() async {
    final dio = Dio();
    final response = await dio.get(
      'https://api.spacexdata.com/v5/launches/upcoming',
    );
    return response.data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upcoming Launches"), centerTitle: true),
      body: FutureBuilder<List<dynamic>>(
        future: futureLaunches,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No upcoming launches found.'));
          }

          final launches = snapshot.data!;
          return ListView.builder(
            itemCount: launches.length,
            itemBuilder: (context, index) {
              final launch = launches[index];
              final name = launch['name'];
              final date = launch['date_utc'] ?? '';
              final formattedDate = date.split('T').first;

              return ListTile(
                leading: const Icon(Icons.rocket),
                title: Text(name),
                subtitle: Text(formattedDate),
              );
            },
          );
        },
      ),
    );
  }
}
