import 'package:bluetooth_projectt/app/ui/skaffold.dart';
import 'package:bluetooth_projectt/features/monitor/presentation/widgets/foot_monitor.dart';
import 'package:flutter/cupertino.dart';

class MonitorScreen extends StatelessWidget {
  const MonitorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Skaffold(
      title: "Monitoring",
      disableListeners: true,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [FootMonitor()],
      ),
    );
  }
}
