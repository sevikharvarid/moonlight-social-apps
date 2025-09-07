import 'package:equatable/equatable.dart';

abstract class OnBoardState extends Equatable {
  const OnBoardState();
}

class OnBoardLoading extends OnBoardState {
  @override
  List<Object?> get props => [];
}

class OnBoardLoaded extends OnBoardState {
  @override
  List<Object?> get props => [];
}
