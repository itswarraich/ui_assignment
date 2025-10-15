import 'package:equatable/equatable.dart';



abstract class BottomNavEvent extends Equatable {
  const BottomNavEvent();

  @override
  List<Object> get props => [];
}


class TabChanged extends BottomNavEvent {
  final int newIndex;

  const TabChanged(this. newIndex);

  @override
  List<Object> get props => [ newIndex];
}



