import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_practise/providers/change_provider.dart';



class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final favList=ref.watch(changeProvider);
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(child: ListView.builder(
                itemCount:favList.filtered.length ,
                itemBuilder: (context,index){
                  final item=favList.filtered[index];
              return ListTile(
                title: Text(item.name),
                trailing: Icon(item.favourite?Icons.favorite:Icons.favorite_border),
              );
            })),

          ],

        ),
        floatingActionButton: FloatingActionButton(onPressed: (){
          ref.read(changeProvider.notifier).addItem();
        },child: Icon(Icons.add),),
      ),
    );
  }
}
