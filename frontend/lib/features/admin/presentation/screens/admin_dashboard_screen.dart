import 'package:flutter/material.dart';
import '../../../../core/api/api_service.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  late Future<Map<String, dynamic>> stats = ApiService.instance.dashboard();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: FutureBuilder<Map<String, dynamic>>(
        future: stats,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) return const Center(child: Text('Failed to load dashboard'));
          final data = snapshot.data!;
          return GridView.count(
            padding: const EdgeInsets.all(16),
            crossAxisCount: 2,
            childAspectRatio: 1.7,
            children: [
              _card('Users', '${data['users']}'),
              _card('Events', '${data['events']}'),
              _card('Registrations', '${data['registrations']}'),
              _card('Engagement', '${(data['engagementRate'] as num).toStringAsFixed(2)}'),
            ],
          );
        },
      ),
    );
  }

  Widget _card(String title, String value) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(title),
          ]),
        ),
      );
}
