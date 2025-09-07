import 'package:equatable/equatable.dart';

abstract class FinderState extends Equatable {
  const FinderState();
}

class FinderLoading extends FinderState {
  @override
  List<Object?> get props => [];
}

class FinderLoaded extends FinderState {
  @override
  List<Object?> get props => [];
}
