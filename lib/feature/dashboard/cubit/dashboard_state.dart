import 'package:equatable/equatable.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();
}

class DashboardLoading extends DashboardState {
  @override
  List<Object?> get props => [];
}

class DashboardLoaded extends DashboardState {
  @override
  List<Object?> get props => [];
}

class DashboardHome extends DashboardState {
  @override
  List<Object?> get props => [];
}
