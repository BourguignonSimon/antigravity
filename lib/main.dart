import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:anitgravity_app/src/rust/api/simple.dart';
import 'package:anitgravity_app/src/rust/frb_generated.dart';
import 'package:anitgravity_app/src/blocs/blocs.dart';
import 'package:anitgravity_app/src/ui/theme/dawn_patrol_theme.dart';
import 'package:anitgravity_app/src/ui/widgets/verdict_orb.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await RustLib.init();
  runApp(const AnitgravityApp());
}

class AnitgravityApp extends StatelessWidget {
  const AnitgravityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Anitgravity',
      theme: DawnPatrolTheme.darkTheme,
      darkTheme: DawnPatrolTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const HomeScaffold(),
    );
  }
}

/// Temporary home scaffold for Story 1.1.
/// Will be replaced by the Morning Delta / Dashboard in later stories.
class HomeScaffold extends StatelessWidget {
  const HomeScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const VerdictOrb(),
            const SizedBox(height: 32),
            Text(
              'Anitgravity',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Dawn Patrol Active',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: DawnPatrolColors.secondary,
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              'Rust Bridge: ${greet(name: "Athlete")}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
