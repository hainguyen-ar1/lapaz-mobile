import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/idol/get_tablet.res.dart';
import 'package:lapaz/data/model/idol/get_zone.res.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';

part 'switch_table_state.dart';

class SwitchTableCubit extends Cubit<SwitchTableState> {
  final IdolRepo idolRepo;
  final UserRepository userRepository;
  final CallRepo callRepo = CallRepo();
  SwitchTableCubit({
    required this.idolRepo,
    required this.userRepository,
  }) : super(
          SwitchTableState(
            status: SwitchTableStatus.initial,
            zones: GetZoneRes(data: []),
            tablets: GetTabletResponse(data: []),
            zoneSelectedIndex: 0,
          ),
        ) {
    getZone();
  }
  int get zoneId => state.zones.data![state.zoneSelectedIndex].id ?? 0;
  void getZone() async {
    var res = await idolRepo.getZone(
        storeId: '${userRepository.getUser()?.storeId ?? 1}');
    if (res.response.data != null) {
      await getTableOfZone(zoneId: res.response.data![0].id ?? 0);
    }
    emit(state.copyWith(zones: res.response));
  }

  getTableOfZone({required int zoneId}) async {
    var res = await idolRepo.getTabletAvilableForTalent(
        storeId: '${userRepository.getUser()?.storeId ?? 1}',
        zoneId: '$zoneId');
    print(res.response.data);
    emit(state.copyWith(tablets: res.response));
  }

  void changeZoneSelectedIndex(
      {required int index,
      required int zoneId,
      required Function onDone}) async {
    emit(state.copyWith(zoneSelectedIndex: index));
    await getTableOfZone(zoneId: zoneId);
    onDone();
  }

  checkJoinCall(
      {required Function(String, String) onSuccess,
      required Function(String) onErr,
      required String tabletId}) async {
    var res = await callRepo.joinCallServer(tabletId: tabletId);
    res.when(success: (response) {
      onSuccess(
          '${response.data?.channelName}', response.data?.agoraToken ?? '');
    }, error: (error) {
      onErr(error.content ?? '');
    });
  }
}
