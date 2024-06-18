import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'conversation_kitchen_state.dart';

class ConversationKitchenCubit extends Cubit<ConversationKitchenState> {
  ConversationKitchenCubit() : super(ConversationKitchenInitial());
}
