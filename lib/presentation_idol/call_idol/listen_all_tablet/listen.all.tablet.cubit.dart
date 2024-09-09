import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/idol/get_tablet.res.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';

part 'listen.all.tablet.cubit.state.dart';

class ListenAllTabletCubit extends Cubit<ListenAllTabletCubitState> {
  final IdolRepo idolRepo;
  final UserRepository userRepository;
  ListenAllTabletCubit({
    required this.idolRepo,
    required this.userRepository,
  }) : super(const ListenAllTabletCubitState(
            listTablet: [], status: ListenAllTabletStatus.initial)) {
    getData();
  }

  getData() async {
    emit(state.copyWith(status: ListenAllTabletStatus.loading));
    var response = await idolRepo.getStoreTablets(
        storeId: '${userRepository.getUser()?.storeId ?? 1}');
    emit(state.copyWith(
        status: ListenAllTabletStatus.success,
        listTablet: response.response.data));
  }
}
