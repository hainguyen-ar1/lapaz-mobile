import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';

class ListenBlackgroundImageCubit extends Cubit<String?> {
  final FirebaseRepo firebaseRepo;
  ListenBlackgroundImageCubit({
    required this.firebaseRepo,
  }) : super(null) {
    firebaseRepo.listenImageBackground().listen((event) {
      emit(event);
    });
  }
}
