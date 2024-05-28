// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:lapaz/data/model/base/status_response.dart';

class WrapResponse<T> {
  StatusResponse statusResponse;
  T response;
  WrapResponse({
    required this.statusResponse,
    required this.response,
  });
}
