import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/api/api_service.dart';

final eventsProvider = FutureProvider<List<dynamic>>((ref) async {
  return ApiService.instance.getEvents();
});

final eventDetailProvider = FutureProvider.family<Map<String, dynamic>, int>((ref, id) async {
  return ApiService.instance.getEvent(id);
});
