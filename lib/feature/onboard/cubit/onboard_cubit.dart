import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moonlight_social_app/feature/onboard/cubit/onboard_state.dart';

class OnBoardCubit extends Cubit<OnBoardState> {
  OnBoardCubit() : super(OnBoardLoading());

  void initCubit() async {
    emit(OnBoardLoading());
    await Future.delayed(const Duration(seconds: 1));
    emit(OnBoardLoaded());
  }
}
