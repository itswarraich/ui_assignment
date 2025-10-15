import 'package:assignment/bloc/bottomnav/bottom_nav_event.dart';
import 'package:assignment/bloc/bottomnav/bottom_nav_state.dart';
import 'package:bloc/bloc.dart';


class BottomNavBloc extends Bloc<BottomNavEvent, BottomNavState>{

  BottomNavBloc(): super(const BottomNavState(0)) {
    on<TabChanged>(_tabchanged);
  }

  void _tabchanged(TabChanged event, Emitter<BottomNavState> emit) {
    emit(state.copyWith(index: event. newIndex));
  }
}