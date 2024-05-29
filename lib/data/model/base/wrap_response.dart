// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:lapaz/data/model/base/status_response.dart';
import 'package:lapaz/data/model/base_service_model/get_status_res.dart';

class WrapResponse<T> {
  StatusResponse statusResponse;
  T response;
  WrapResponse({
    required this.statusResponse,
    required this.response,
  });

  void when(
      {required Function(T response) success,
      required Function(StatusResponse error) error}) async {
    if (isSuccess(status: statusResponse.status)) {
      success(response);
    } else {
      error(statusResponse);
    }
  }
}
