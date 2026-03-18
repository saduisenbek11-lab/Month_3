/*import 'package:flutter_application_2_1/Home/home_State.dart';
import 'package:flutter_application_2_1/dataBase/app_reposit.dart';
import 'package:flutter_application_2_1/todo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Homeviuvmodel {
  final AppReposit repo ;

  Homeviuvmodel({required this.repo});

  Future<List<Todo>> fetchList() => repo.getList();
}
class HomeCubit extends Cubit<HomeState>{
  final Homeviuvmodel vm ;

  HomeCubit ({required this.vm}) : super(HomeState.initial());

  Future<void> fetchList() async {
    try{
   final items =await vm.fetchList();
   if(items.isEmpty){
    emit(state.copyWith(item: [] , isError: false));
   }else{
   emit(state.copyWith(item: items , isError: false));
   }
    }catch (e) {
     emit(state.copyWith(item: [], isError: true));
    }
  }
}  */