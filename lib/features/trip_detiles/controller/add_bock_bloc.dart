import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'add_bock_event.dart';
part 'add_bock_state.dart';

class AddBockBloc extends Bloc<AddBockEvent, AddBockState> {
  AddBockBloc() : super(AddBockInitial()) {
    on<ChangePeopleNumberEvent>(_changeNumberOfPeople);
  }
  int numberOfPeople = 1;
  FutureOr<void> _changeNumberOfPeople (ChangePeopleNumberEvent event,Emitter<AddBockState>emit){
    numberOfPeople = event.numberOfPeople;
    emit(ChangeNumberOfPeopleState(numberOfPeople:numberOfPeople ) );
  }

}


