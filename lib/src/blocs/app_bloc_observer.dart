import 'package:flutter_bloc/flutter_bloc.dart';

/// Global observer for all BLoC events and transitions.
/// Logs state changes during development.
class AppBlocObserver extends BlocObserver {
  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    // TODO: Add logging (Sentry or local) in future story
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    // TODO: Add error reporting (Sentry) in future story
  }
}
