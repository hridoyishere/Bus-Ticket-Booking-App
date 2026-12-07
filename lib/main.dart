import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_theme.dart';
import 'data/demo_bus_repository.dart';
import 'screens/main_shell.dart';
import 'state/bus_store.dart';
import 'auth/auth_gate.dart';

void main() => runApp(const BusApp());

class BusApp extends StatelessWidget {
  const BusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // Later: replace DemoBusRepository() with ApiBusRepository()
      create: (_) => BusStore(DemoBusRepository())..loadAll(),
      child: MaterialApp(
        title: 'BusGo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const AuthGate(),
        routes: {
        '/home': (context) => const MainShell(),
      },
      ),
    );
  }
}
