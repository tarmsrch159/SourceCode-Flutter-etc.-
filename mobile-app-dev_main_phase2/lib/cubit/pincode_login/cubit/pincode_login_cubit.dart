import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'pincode_login_state.dart';

class PincodeLoginCubit extends Cubit<PincodeLoginState> {
  PincodeLoginCubit() : super(PincodeLoginInitial());

  bool _isLogin = false;
  bool get isLogin => _isLogin;

  bool _isNotificationHome = false;
  bool get isNotificationHome => _isNotificationHome;

  // * Pincode login
  void pincodeLogin({isLogin = false}) {
    _isLogin = isLogin;
  }

  // * Notification home
  void notificationHome({isNotificationHome = false}) {
    _isNotificationHome = isNotificationHome;
  }
}
