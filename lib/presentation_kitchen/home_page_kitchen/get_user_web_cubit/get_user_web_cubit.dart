import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/login/response/get_user.res.dart';
import 'package:lapaz/data/services/user_services.dart';

part 'get_user_web_state.dart';

class GetUserWebCubit extends Cubit<GetUserWebState> {
  final ServiceUser _serviceUser = ServiceUser();
  GetUserWebCubit()
      : super(GetUserWebState(userResponse: GetUserResponse(), userId: 0)) {
    getUser();
  }
  getUser() async {
    var res = await _serviceUser.getUserModel();
    res.when(success: (data) {
      var userId = data.data?.id ?? 0;
      emit(state.copyWith(userResponse: data, userId: userId));
    }, error: (error) {
      emit(state.copyWith(userResponse: GetUserResponse()));
    });
  }
}
