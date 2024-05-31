import 'package:lapaz/data/model/base/res.enum.dart';

StatusRes getStatusRes({required String? status}) {
  return StatusRes.values.firstWhere((element) => element.text == status,
      orElse: () => StatusRes.error);
}

bool isSuccess({required String? status}) {
  return getStatusRes(status: status) == StatusRes.success;
}

bool isStatusSuccess({required StatusRes? status}) {
  return status == StatusRes.success;
}
