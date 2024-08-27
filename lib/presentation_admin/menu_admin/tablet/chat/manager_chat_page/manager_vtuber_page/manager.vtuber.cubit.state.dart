import 'package:equatable/equatable.dart';
import 'package:lapaz/data/model/chat/template.message.model.dart';

class ManagerVtuberCubitState extends Equatable {
  final VtuberStatus status;
  final bool openPopupAddNew;
  final List<TemplateMessageModel> listTemplate;
  final List<bool> listHandle;
  const ManagerVtuberCubitState({
    required this.listTemplate,
    required this.listHandle,
    required this.status,
    required this.openPopupAddNew,
  });

  @override
  List<Object> get props =>
      [status, listTemplate, listTemplate.length, openPopupAddNew, listHandle, listHandle.length];

  ManagerVtuberCubitState copyWith(
      {List<TemplateMessageModel>? listTemplate,
      List<bool>? listHandle,
      VtuberStatus? status,
      bool? openPopupAddNew}) {
    return ManagerVtuberCubitState(
      listTemplate: listTemplate ?? this.listTemplate,
      listHandle: listHandle ?? this.listHandle,
      status: status ?? this.status,
      openPopupAddNew: openPopupAddNew ?? this.openPopupAddNew,
    );
  }
}

enum VtuberStatus { initial, loading, success, error }
