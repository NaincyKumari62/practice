
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_practise/model/items.dart';
import 'package:riverpod_practise/providers/providr_state.dart';

final changeProvider=StateNotifierProvider<FavroiteProvider,ProvidrState>((ref){
  return FavroiteProvider();
});

class FavroiteProvider extends StateNotifier<ProvidrState>{
  FavroiteProvider():super(ProvidrState(filtered: [], unFiltered: [], search: ''));

  void addItem(){
    List<Item> item=[
     Item(name: "Bicycle", favourite: true, id: 2),
      Item(name: "Scooty", favourite: false, id: 4),
      Item(name: "Plane", favourite: true, id: 2),
      Item(name: "Helicopter", favourite: false, id: 1),
      Item(name: "van", favourite: true, id: 0),
      Item(name: "Car", favourite: false, id: 6),

    ];

    state=state.copyWith(filtered: item.toList(),unFiltered: item.toList());
  }
}