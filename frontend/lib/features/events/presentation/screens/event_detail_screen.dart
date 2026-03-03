import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/event_provider.dart';
import '../../../../core/api/api_service.dart';

class EventDetailScreen extends ConsumerWidget {
  final int eventId;
  const EventDetailScreen({super.key, required this.eventId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final event = ref.watch(eventDetailProvider(eventId));
    return Scaffold(
      appBar: AppBar(title: const Text('Event Details')),
      body: event.when(
        data: (e) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(e['title'] as String, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text(e['description'] as String),
            const SizedBox(height: 8),
            Text('Location: ${e['location']}'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () async {
                  await ApiService.instance.register(eventId);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registered successfully')));
                  }
                },
                child: const Text('Register'),
              ),
            )
          ]),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Could not load event')),
      ),
    );
  }
}
