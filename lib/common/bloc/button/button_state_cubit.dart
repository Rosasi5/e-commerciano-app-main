import 'package:dartz/dartz.dart';//for handling the data if it is successful or not using either
import 'package:ecommerce/common/bloc/button/button_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/usecase/usecase.dart';

class ButtonStateCubit extends Cubit<ButtonState> {
  ButtonStateCubit() : super(ButtonInitialState());


  Future<void> execute({dynamic params,required UseCase usecase }) async {
    emit(ButtonLoadingState());//emit the loading state when the button is pressed
    try {
      Either returnedData = await usecase.call(params: params);//call the usecase to get the data
      returnedData.fold(//fold is used to handle the data if it is successful or not
        (error) {
          emit(
            ButtonFailureState(
            errorMessage: error
          )
         );
        },
        (data) {
          emit(ButtonSuccessState());
        }
      );

    } catch (e) {
      emit(
        ButtonFailureState(
          errorMessage: e.toString()
        )
      );
    }
  }
}