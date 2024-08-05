import 'package:equatable/equatable.dart';
import 'package:lapaz/data/model/chat/template.message.model.dart';

class ManagerVtuberCubitState extends Equatable {
  final VtuberStatus status;
  final bool openPopupAddNew;
  final List<TemplateMessageModel> listTemplate;
  const ManagerVtuberCubitState({
    required this.listTemplate,
    required this.status,
    required this.openPopupAddNew,
  });

  @override
  List<Object> get props =>
      [status, listTemplate, listTemplate.length, openPopupAddNew];

  ManagerVtuberCubitState copyWith(
      {List<TemplateMessageModel>? listTemplate,
      VtuberStatus? status,
      bool? openPopupAddNew}) {
    return ManagerVtuberCubitState(
      listTemplate: listTemplate ?? this.listTemplate,
      status: status ?? this.status,
      openPopupAddNew: openPopupAddNew ?? this.openPopupAddNew,
    );
  }
}

enum VtuberStatus { initial, loading, success, error }
