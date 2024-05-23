// ignore_for_file: public_member_api_docs, sort_constructors_first
class StatusResponse {
  String? status;
  String? title;
  String? content;
  Function? handleOk;
  Function? handleCancel;
  StatusResponse({
    this.status,
    this.title,
    this.content,
    this.handleOk,
    this.handleCancel,
  });
}
