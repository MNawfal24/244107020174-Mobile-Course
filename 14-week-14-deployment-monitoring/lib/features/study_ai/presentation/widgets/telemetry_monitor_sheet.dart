import 'package:flutter/material.dart';
import '../../../../services/telemetry_service.dart';

class TelemetryMonitorSheet extends StatefulWidget {
  const TelemetryMonitorSheet({super.key});

  @override
  State<TelemetryMonitorSheet> createState() => _TelemetryMonitorSheetState();
}

class _TelemetryMonitorSheetState extends State<TelemetryMonitorSheet> {
  @override
  Widget build(BuildContext context) {
    final logs = TelemetryService.instance.auditLogs;

    return Container(
      padding: const EdgeInsets.all(16),
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Telemetry & Beta Monitor',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Divider(),
          const Text(
            'App Version: v1.1.0+2 Beta\nChannel: Internal Testing Track',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.analytics, size: 16),
                label: const Text('Log Event'),
                onPressed: () async {
                  await TelemetryService.instance.logEvent(
                    name: 'beta_feedback_sent',
                    parameters: {
                      'screen_name': 'study_ai_page',
                      'email': 'user@polinema.ac.id', // Harus tersanitasi
                    },
                  );
                  setState(() {});
                },
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.bug_report, size: 16),
                label: const Text('Non-Fatal Error'),
                onPressed: () async {
                  try {
                    throw const FormatException('Simulasi parsing error beta');
                  } catch (e, stack) {
                    await TelemetryService.instance.recordNonFatalError(
                      e,
                      stack,
                      reason: 'Testing non-fatal capture',
                    );
                  }
                  setState(() {});
                },
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade100),
                icon: const Icon(Icons.warning, size: 16, color: Colors.red),
                label: const Text('Fatal Crash', style: TextStyle(color: Colors.red)),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Simulasi Fatal Crash?'),
                      content: const Text('Ini akan menghentikan aplikasi untuk menguji Crashlytics.'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                          onPressed: () {
                            Navigator.pop(ctx);
                            TelemetryService.instance.triggerTestFatalCrash();
                          },
                          child: const Text('Crash', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Audit Log Telemetri Lokal:',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: logs.isEmpty
                ? const Center(child: Text('Belum ada log telemetri tercatat.'))
                : ListView.builder(
                    itemCount: logs.length,
                    itemBuilder: (ctx, idx) {
                      final log = logs[idx];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        child: ListTile(
                          dense: true,
                          title: Text('${log.typeLabel}: ${log.name}'),
                          subtitle: Text(
                            'Params: ${log.parameters}\nTime: ${log.timestamp.toLocal()}',
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
