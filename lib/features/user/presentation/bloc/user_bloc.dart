import 'package:bloc/bloc.dart';
import 'package:flutter_template/core/di/depandancy_injection.dart';
import 'package:flutter_template/features/user/domain/repository/user_repository.dart';
import 'package:meta/meta.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final userRepository = di<UserRepository>();
  UserBloc() : super(UserInitial()) {
    on<UserEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
