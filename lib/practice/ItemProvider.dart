

import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_practise/practice/item.dart';


final ItemProvider=StateNotifierProvider<ItemNotifier,List<Item>>((ref){
  return ItemNotifier();
});

class ItemNotifier extends StateNotifier<List<Item>>{
  ItemNotifier():super([]);

  void add(String name){
    final item=Item(id: DateTime.now().millisecondsSinceEpoch, name: name);
    state.add(item);
    state=state.toList();
  }

  void delete(int id){
    state.removeWhere((item)=>item.id==id);
    state=state.toList();
  }

  void update(int id,String name){
  final updatedName=state.indexWhere((item)=>item.id==id);
  state[updatedName].name=name;
    state=state.toList();

  }
}