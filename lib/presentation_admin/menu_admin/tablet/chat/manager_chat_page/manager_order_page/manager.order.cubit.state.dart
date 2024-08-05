import 'package:equatable/equatable.dart';
import 'package:lapaz/data/model/chat/template.message.model.dart';

class ManagerOrderCubitState extends Equatable {
  final VtuberStatus status;
  final bool openPopupAddNew;
  final List<TemplateMessageModel> listTemplate;
  const ManagerOrderCubitState({
    required this.listTemplate,
    required this.status,
    required this.openPopupAddNew,
  });

  @override
  List<Object> get props =>
      [status, listTemplate, listTemplate.length, openPopupAddNew];

  ManagerOrderCubitState copyWith(
      {List<TemplateMessageModel>? listTemplate,
      VtuberStatus? status,
      bool? openPopupAddNew}) {
    return ManagerOrderCubitState(
      listTemplate: listTemplate ?? this.listTemplate,
      status: status ?? this.status,
      openPopupAddNew: openPopupAddNew ?? this.openPopupAddNew,
    );
  }
}

enum VtuberStatus { initial, loading, success, error }
