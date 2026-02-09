import 'package:equatable/equatable.dart';

enum ReadinessStatus { initial, loading, loaded, error }

class ReadinessState extends Equatable {
  final ReadinessStatus status;
  final double? overallScore;
  final String? verdictLabel;
  final String? errorMessage;

  const ReadinessState({
    this.status = ReadinessStatus.initial,
    this.overallScore,
    this.verdictLabel,
    this.errorMessage,
  });

  ReadinessState copyWith({
    ReadinessStatus? status,
    double? overallScore,
    String? verdictLabel,
    String? errorMessage,
  }) {
    return ReadinessState(
      status: status ?? this.status,
      overallScore: overallScore ?? this.overallScore,
      verdictLabel: verdictLabel ?? this.verdictLabel,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, overallScore, verdictLabel, errorMessage];
}
