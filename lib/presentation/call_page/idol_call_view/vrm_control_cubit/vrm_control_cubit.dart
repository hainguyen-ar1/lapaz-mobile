import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';

part 'vrm_control_state.dart';

class VrmControlCubit extends Cubit<VrmControlState> {
  final CallRepo callRepo;
  final int roomId;
  VrmControlCubit({required this.callRepo, required this.roomId})
      : super(const VrmControlState(
          userControlVrm: UserShowVrm.admin,
          currentVrm: '',
          currentVrma: '',
        ));
}
