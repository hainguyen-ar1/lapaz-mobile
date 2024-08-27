import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/chat/template.message.model.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';

import 'manager.vtuber.cubit.state.dart';

class ManagerVtuberCubit extends Cubit<ManagerVtuberCubitState> {
  final AdminRepo adminRepo;
  final int roomId;
  final TextEditingController controllerNameTemplate = TextEditingController();
  final TextEditingController controllerContentTemplate =
      TextEditingController();
  bool isUpdate = false;
  int idUpdate = -1;
  ManagerVtuberCubit({required this.roomId, required this.adminRepo})
      : super(const ManagerVtuberCubitState(
            listTemplate: [],
            status: VtuberStatus.initial,
            openPopupAddNew: false, listHandle: [])) {
    getListTemplates();
  }

  getListTemplates() async {
    emit(state.copyWith(status: VtuberStatus.loading));
    var response =
        await adminRepo.getTemplateMessage(roomType: RoomTypeEnum.chatTalent);
    List<bool> listHandleGen = [];
    if (response.response.data != null) {
      listHandleGen = response.response.data!.map((item) => false).toList();
    }
    emit(state.copyWith(
        status: VtuberStatus.success,
        listTemplate: response.response.data,
        listHandle: listHandleGen));
  }

  void onPopupAddMessage(
      {required bool isUpdateAction,
      String? name,
      String? content,
      int? index}) {
    isUpdate = isUpdateAction;
    if (isUpdate) {
      controllerNameTemplate.text = name ?? "";
      controllerContentTemplate.text = content ?? "";
      idUpdate = index ?? -1;
    }
    emit(state.copyWith(openPopupAddNew: true));
  }

  void offPopupAddMessage() {
    controllerNameTemplate.text = "";
    controllerContentTemplate.text = "";
    idUpdate = -1;
    emit(state.copyWith(openPopupAddNew: false));
  }

  senTemplateMessage() async {
    if (controllerNameTemplate.text.isEmpty ||
        controllerContentTemplate.text.isEmpty) {
      return;
    }
    emit(state.copyWith(status: VtuberStatus.loading));
    if (isUpdate) {
      var response = await adminRepo.editTemplate(
        id: idUpdate,
        name: controllerNameTemplate.text,
        content: controllerContentTemplate.text,
        roomType: RoomTypeEnum.chatTalent.name,
      );
      if (response.statusResponse is StatusSucess &&
          response.response.data != null &&
          response.response.data?.id != null) {
        int index = -1;
        for (var i = 0; i < state.listTemplate.length; i++) {
          if (state.listTemplate[i].id == response.response.data?.id) {
            index = i;
            break;
          }
        }
        if (index != -1) {
          List<TemplateMessageModel> newList = List.from(state.listTemplate);
          newList[index] = response.response.data!;
          emit(state.copyWith(
              status: VtuberStatus.success, listTemplate: newList));
          onChangeEdit(index, false);
        } else {
          emit(state.copyWith(status: VtuberStatus.error));
        }
      } else {
        emit(state.copyWith(status: VtuberStatus.error));
      }
    } else {
      var response = await adminRepo.addNewTemplate(
        name: controllerNameTemplate.text,
        content: controllerContentTemplate.text,
        roomType: RoomTypeEnum.chatTalent.name,
      );
      if (response.statusResponse is StatusSucess &&
          response.response.data != null) {
        controllerNameTemplate.text = "";
        controllerContentTemplate.text = "";
        emit(state.copyWith(
            status: VtuberStatus.success,
            listTemplate: [response.response.data!, ...state.listTemplate],
            listHandle: [false, ...state.listHandle]));
      } else {
        emit(state.copyWith(status: VtuberStatus.error));
      }
    }
    offPopupAddMessage();
  }

  deleteTempalate(int index) async {
    emit(state.copyWith(status: VtuberStatus.loading));
    try {
      await adminRepo.deleteTemplate(id: state.listTemplate[index].id ?? -1);
    } catch (e) {}
    List<TemplateMessageModel> newList = List.from(state.listTemplate);
    List<bool> newListHandle = List.from(state.listHandle);
    newList.removeAt(index);
    newListHandle.removeAt(index);
    if (isUpdate) {
      offPopupAddMessage();
    }
    emit(state.copyWith(
      status: VtuberStatus.success,
      listTemplate: newList,
      listHandle: newListHandle,
    ));
  }

    void onChangeEdit(int index, bool p0) {
    List<bool> newList = List.from(state.listHandle);
    newList[index] = p0;
    emit(state.copyWith(listHandle: newList));
  }
}
