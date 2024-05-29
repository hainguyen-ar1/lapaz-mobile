import 'package:lapaz/data/model/base/status_response.dart';
import 'package:lapaz/data/model/base_service_model/enum_base.dart';

class StatusSucess extends StatusResponse {
  final String? title;
  final String? content;
  final Function? handleOk;
  final Function? handleCancel;

  StatusSucess({this.title, this.content, this.handleOk, this.handleCancel})
      : super(
          status: StatusRes.success.text,
          title: title ?? StatusRes.success.text,
          content: content ?? StatusRes.success.text,
          handleOk: handleOk,
          handleCancel: handleCancel,
        );
}
