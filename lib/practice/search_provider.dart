

import 'package:flutter_riverpod/legacy.dart';
final Search=StateNotifierProvider<SearchProvider,SearchState>((ref){
  return SearchProvider();
});


class SearchProvider extends StateNotifier<SearchState>{
  SearchProvider():super(SearchState(name: '',isChange: false));

  void search(String query){
    state=state.copyWith(name: "");
  }

  void onChanged(bool isChange){
    state=state.copyWith(isChange: state.isChange);
  }
}


class SearchState{

  final String name;
  final bool isChange;

  SearchState({required this.name,required this.isChange});

  SearchState copyWith({ String? name , bool? isChange}){
    return SearchState(name:name??this.name, isChange: isChange??this.isChange);
  }

}