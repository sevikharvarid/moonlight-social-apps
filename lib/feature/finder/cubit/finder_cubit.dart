import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moonlight_social_app/feature/finder/cubit/finder_state.dart';

class FinderCubit extends Cubit<FinderState> {
  FinderCubit() : super(FinderLoading());

  void initCubit() async {
    emit(FinderLoading());
    await Future.delayed(const Duration(seconds: 2));
    emit(FinderLoading());
  }
}
