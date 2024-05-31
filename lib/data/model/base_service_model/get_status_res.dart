import 'package:lapaz/data/model/base_service_model/enum_base.dart';

StatusRes getStatusRes({required String? status}) {
  return StatusRes.values.firstWhere((element) => element.text == status,
      orElse: () => StatusRes.error);
}

bool isSuccess({required String? status}) {
  return getStatusRes(status: status) == StatusRes.success;
}
