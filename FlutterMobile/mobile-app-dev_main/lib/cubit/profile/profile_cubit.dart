import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../threads/eworkflow/eworkflow_threads.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  Future<void> fetchProfileApi() async {
    var response = await EWorkFlowThreads().infoProfileThreads();
    print(
        "ProfileCubit::fetchProfileApi -> fetch taskList response : ${response}");

    emit(ProfileLoaded(response));
  }
}
