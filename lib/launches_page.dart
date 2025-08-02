import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'launch_details_page.dart';
import 'models/launch_model.dart'; //

class LaunchesPage extends StatefulWidget {
  const LaunchesPage({super.key});

  @override
  State<LaunchesPage> createState() => _LaunchesPageState();
}

class _LaunchesPageState extends State<LaunchesPage> {
  late Future<List<Launch>> futureLaunches;

  @override
  void initState() {
    super.initState();
    futureLaunches = fetchLaunches();
  }

  Future<List<Launch>> fetchLaunches() async {
    final dio = Dio();
    final response = await dio.get(
      'https://api.spacexdata.com/v5/launches/past?limit=30&order=desc',
    );

    final List data = response.data;
    return data.map((json) => Launch.fromJson(json)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Past Launches'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Launch>>(
        future: futureLaunches,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Failed to load launches'),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        futureLaunches = fetchLaunches();
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No launches found.'));
          }

          final launches = snapshot.data!;
          return ListView.builder(
            itemCount: launches.length,
            itemBuilder: (context, index) {
              final launch = launches[index];
              return ListTile(
                leading: CircleAvatar(
                  radius: 25,
                  backgroundImage: launch.image != null
                      ? NetworkImage(launch.image!)
                      : const AssetImage('assets/images/rocket.jpg')
                  as ImageProvider,
                ),
                title: Text(
                  launch.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(launch.date.split('T').first),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LaunchDetailsPage(
                        imagePath: launch.image ?? 'assets/images/rocket.jpg',
                        title: launch.name,
                        status: "N/A", // مش
                        description: launch.details ?? 'No description available.',
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
