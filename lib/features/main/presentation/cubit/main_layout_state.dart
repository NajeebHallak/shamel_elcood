part of 'main_layout_cubit.dart';

@immutable
abstract class MainLayoutState {}

class MainLayoutInitial extends MainLayoutState {}

class MainLayoutChange extends MainLayoutState {
  final int currentIndex;
  MainLayoutChange({required this.currentIndex});
}
