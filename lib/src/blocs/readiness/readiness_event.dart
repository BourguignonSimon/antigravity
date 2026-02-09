import 'package:equatable/equatable.dart';

abstract class ReadinessEvent extends Equatable {
  const ReadinessEvent();

  @override
  List<Object?> get props => [];
}

class ReadinessRequested extends ReadinessEvent {
  const ReadinessRequested();
}

class SubjectiveInputSubmitted extends ReadinessEvent {
  final int mood;
  final int energy;

  const SubjectiveInputSubmitted({required this.mood, required this.energy});

  @override
  List<Object?> get props => [mood, energy];
}

class ReadinessOverridden extends ReadinessEvent {
  final double overrideValue;

  const ReadinessOverridden({required this.overrideValue});

  @override
  List<Object?> get props => [overrideValue];
}
