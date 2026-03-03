import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/event_provider.dart';

class EventListScreen extends ConsumerWidget {
  const EventListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Cultural Events')),
      body: events.when(
        data: (items) => items.isEmpty
            ? const Center(child: Text('No events available'))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                itemBuilder: (_, i) {
                  final e = items[i] as Map<String, dynamic>;
                  return Card(
                    child: ListTile(
                      title: Text(e['title'] as String),
                      subtitle: Text(e['location'] as String),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => context.go('/events/${e['id']}'),
                    ),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Failed to load events')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/ai'),
        label: const Text('AI Assistant'),
        icon: const Icon(Icons.auto_awesome),
      ),
    );
  }
}
