import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/admin/get_list_motion.res.dart';
import 'package:lapaz/data/repositories/call_repo.dart';

part 'listen.idol.and.motion.cubit.state.dart';

class ListenIdolAndMotionCubit extends Cubit<ListenIdolAndMotionCubitState> {
  final CallRepo callRepo;
  final String roomId;
  late StreamSubscription<int> streamListenIdolAdminId;
  late StreamSubscription<int> streamListenMotionAdminIdInCall;

  ListenIdolAndMotionCubit({required this.callRepo, required this.roomId})
      : super(const ListenIdolAndMotionCubitState(listMotion: [])) {
    listenIdolAdminId();
    listenMotionAdminIdInCall();
  }

  listenIdolAdminId() async {
    streamListenIdolAdminId =
        callRepo.listenIdolAdminIdInCall(callId: roomId).listen((event) {
      emit(state.copyWith(idolIdSelected: event));
      getMotionNew();
    });
  }

  listenMotionAdminIdInCall() async {
    streamListenMotionAdminIdInCall = callRepo
        .listenMotionAdminIdInCall(callId: roomId)
        .listen((event) {
      emit(state.copyWith(motionIdSelected: event));
    });
  }

  getMotionNew() async {
    var response = await callRepo.getListMotionNew(state.idolIdSelected ?? 0);
    List<DataListMotion> listMotion = List.generate(
        response.length,
        (index) => DataListMotion(
            id: response[index].id,
            nameMotion: response[index].name,
            nameView: response[index].name));
    emit(state.copyWith(listMotion: listMotion));
  }

  @override
  Future<void> close() async {
    streamListenIdolAdminId.cancel();
    streamListenMotionAdminIdInCall.cancel();
    super.close();
  }
}
