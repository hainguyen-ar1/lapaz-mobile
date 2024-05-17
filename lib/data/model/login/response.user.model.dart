import 'package:lapaz/data/model/enum/enum.dart';
import 'package:lapaz/data/model/error/error.model.dart';

class ResponseModel<T> {
  ErrorModel? errorModel;
  T? response;
  ResponseModel({
    this.response,
  });
}

class ResponseStatusModel {
  ResponseStatus status;
  String message;
  ResponseStatusModel({
    required this.status,
    required this.message,
  });
}

getResponseStatus(String status) {
  switch (status) {
    case "success":
      return ResponseStatus.success;
    case "error":
      return ResponseStatus.error;
    default:
      return ResponseStatus.error;
  }
}
