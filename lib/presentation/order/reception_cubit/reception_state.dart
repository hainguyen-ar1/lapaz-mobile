part of 'reception_cubit.dart';

class ReceptionState extends Equatable {
  final bool showHistory;
  const ReceptionState({required this.showHistory});

  @override
  List<Object> get props => [showHistory];

  ReceptionState copyWith({bool? showHistory}) {
    return ReceptionState(showHistory: showHistory ?? this.showHistory);
  }
}
