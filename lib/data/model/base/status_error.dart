import 'package:lapaz/data/model/base/status_response.dart';
import 'package:lapaz/data/model/base_service_model/enum_base.dart';

class StatusError extends StatusResponse {
  final String? title;
  final String content;
  final Function? handleOk;
  final Function? handleCancel;

  StatusError(
      {this.title, required this.content, this.handleOk, this.handleCancel})
      : super(
          status: StatusRes.error.text,
          title: title ?? StatusRes.error.text,
          content: content,
          handleOk: handleOk,
          handleCancel: handleCancel,
        );
}
