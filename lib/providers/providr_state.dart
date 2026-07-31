import 'package:riverpod_practise/model/items.dart';

class ProvidrState {
  final List<Item> filtered;
  final List<Item> unFiltered;
  final String search;

  ProvidrState({ required this.filtered, required this.unFiltered, required this.search});

  ProvidrState copyWith({
    List<Item>? filtered,
     List<Item>? unFiltered,
     String? search
}){
    return ProvidrState(filtered: filtered??this.filtered, unFiltered: unFiltered??this.unFiltered, search: search??this.search);
  }

}