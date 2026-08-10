import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

class NavigationCubit extends Cubit<int> {
  NavigationCubit() : super(0);

  void changeTap(int index) {
    emit(index);
  }
}
