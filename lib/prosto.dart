import 'package:flutter_bloc/flutter_bloc.dart';

class AddCubit extends Cubit<String?> {
  AddCubit() : super(null);

  void addTask(String text) {
    if (text.trim().isEmpty) {
      emit("error");
    } else {
      emit("success");
    }
  }

  void reset() => emit(null);
}