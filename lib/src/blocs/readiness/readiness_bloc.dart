import 'package:flutter_bloc/flutter_bloc.dart';
import 'readiness_event.dart';
import 'readiness_state.dart';

/// Manages readiness score state.
/// Calculation logic will be implemented in Stories 1.4 and 2.4.
class ReadinessBloc extends Bloc<ReadinessEvent, ReadinessState> {
  ReadinessBloc() : super(const ReadinessState()) {
    on<ReadinessRequested>(_onReadinessRequested);
    on<SubjectiveInputSubmitted>(_onSubjectiveInputSubmitted);
    on<ReadinessOverridden>(_onReadinessOverridden);
  }

  Future<void> _onReadinessRequested(
    ReadinessRequested event,
    Emitter<ReadinessState> emit,
  ) async {
    emit(state.copyWith(status: ReadinessStatus.loading));
    // TODO: Story 1.4 - Call Rust core for readiness calculation
    emit(state.copyWith(status: ReadinessStatus.initial));
  }

  Future<void> _onSubjectiveInputSubmitted(
    SubjectiveInputSubmitted event,
    Emitter<ReadinessState> emit,
  ) async {
    // TODO: Story 2.1 - Persist subjective input via Rust bridge
  }

  Future<void> _onReadinessOverridden(
    ReadinessOverridden event,
    Emitter<ReadinessState> emit,
  ) async {
    // TODO: Story 2.3 - Apply manual override via Rust bridge
  }
}
