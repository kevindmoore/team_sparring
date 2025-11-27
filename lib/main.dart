import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import 'router/app_router.dart';

import 'signals/tournament_signal.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SignalsObserver.instance = null;
  await initTournament();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter();

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'ATA Team Sparring',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      routerConfig: appRouter.config(),
    );
  }
}
