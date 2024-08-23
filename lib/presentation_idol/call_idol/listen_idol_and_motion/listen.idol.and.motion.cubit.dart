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
    listenIdolId();
    listenMotionIdInCall();
  }

  listenIdolId() async {
    streamListenIdolAdminId =
        callRepo.listenIdolIdInCall(callId: roomId).listen((event) {
      emit(state.copyWith(idolIdSelected: event));
      getMotion();
    });
  }

  listenMotionIdInCall() async {
    streamListenMotionAdminIdInCall = callRepo
        .listenMotionIdInCall(callId: roomId)
        .listen((event) {
      emit(state.copyWith(motionIdSelected: event));
    });
  }

  getMotion() async {
    var response = await callRepo.getListMotionNew(state.idolIdSelected ?? 0);
    List<DataListMotion> listMotion = List.generate(
        response.length,
        (index) => DataListMotion(
            id: response[index].id,
            nameMotion: response[index].name,
            nameView: response[index].name));
    emit(state.copyWith(listMotion: listMotion));
  }

  changeMotion({required DataListMotion motion}) {
    callRepo.changeMotion(
        roomId: roomId,
        motionId: motion.id ?? -1,
      );
  }

  @override
  Future<void> close() async {
    streamListenIdolAdminId.cancel();
    streamListenMotionAdminIdInCall.cancel();
    super.close();
  }
}
