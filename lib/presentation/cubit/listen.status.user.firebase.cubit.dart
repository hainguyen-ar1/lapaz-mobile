//
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';

class ListenStatusUserFirebaseCubit extends Cubit<StatusUserFirebase> {
  final int currentUserId;
  final FirebaseRepo firebaseRepo;
  final AuthenticationRepository authenticationRepository;
  ListenStatusUserFirebaseCubit(
      {required this.currentUserId,
      required this.firebaseRepo,
      required this.authenticationRepository})
      : super(StatusUserFirebase.available) {
    firebaseRepo
        .listenStatusUserFirebaseStream(currentUserId.toString())
        .listen((event) {
      emit(event);
    });
  }

  callHadGuest() async{
    if (state == StatusUserFirebase.available) {
     await  authenticationRepository.callHadGuest();
    }
  }
}
