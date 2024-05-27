// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class ErrorState extends Equatable {
  final ErrorStatus status;
  final String messageErr;
  const ErrorState({this.status = ErrorStatus.close, this.messageErr = ''});

  ErrorState copyWith({
    ErrorStatus? status,
    String? messageErr,
  }) {
    return ErrorState(
      status: status ?? this.status,
      messageErr: messageErr ?? this.messageErr,
    );
  }

  @override
  List<Object> get props => [status, messageErr];
}

enum ErrorStatus { showing, close }
