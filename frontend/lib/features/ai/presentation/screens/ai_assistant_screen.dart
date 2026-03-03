import 'package:flutter/material.dart';
import '../../../../core/api/api_service.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final ctrl = TextEditingController();
  bool loading = false;
  Map<String, dynamic>? response;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Cultural Assistant')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: ctrl, decoration: const InputDecoration(labelText: 'Ask a question')),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: loading
                  ? null
                  : () async {
                      setState(() => loading = true);
                      final res = await ApiService.instance.askAi(ctrl.text.trim());
                      setState(() {
                        response = res;
                        loading = false;
                      });
                    },
              child: loading
                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Ask'),
            ),
          ),
          const SizedBox(height: 24),
          if (response == null)
            const Expanded(child: Center(child: Text('Ask about events, awards, or culture facts.')))
          else
            Card(
              child: ListTile(
                title: Text('Category: ${response!['category']}'),
                subtitle: Text(response!['answer'] as String),
              ),
            ),
        ]),
      ),
    );
  }
}
