import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moonlight_social_app/feature/dashboard/cubit/dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit() : super(DashboardLoading());

  int? currentIndex;

  void initCubit() async {
    emit(DashboardLoading());
    await Future.delayed(const Duration(seconds: 1));
    emit(DashboardLoaded());
  }

  FutureOr<void> changePage(
    int? index,
  ) async {
    currentIndex = index!;

    if (index == 0) {
      emit(DashboardHome());
    }

    if (index == 1) {
      emit(DashboardHome());
    }

    if (index == 2) {
      emit(DashboardHome());
    }

    if (index == 2) {
      emit(DashboardHome());
    }

    if (index == 2) {
      emit(DashboardHome());
    }
  }
}
