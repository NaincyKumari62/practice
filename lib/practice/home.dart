




import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_practise/practice/ItemProvider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final item=ref.watch(ItemProvider);
    return Scaffold(body: item.isEmpty?Text("No Data"):
    ListView.builder(
        itemCount: item.length,
        itemBuilder:(context,index){
          final itm=item[index];
      return ListTile(
        title:Text(itm.name),
        trailing: Row(mainAxisSize: MainAxisSize.min,
          children: [
           Consumer(builder: (context,ref,child){
             return  IconButton(onPressed: (){
      ref.read(ItemProvider.notifier).delete(itm.id);
      }, icon: Icon(Icons.delete));}
      ),
          Consumer(builder: (context,ref,child){
          return
            IconButton(onPressed: (){
              ref.read(ItemProvider.notifier).update(itm.id, "name");
            }, icon: Icon(Icons.edit));})


          ],
        ),
      );
    }),
      floatingActionButton: FloatingActionButton(onPressed: (){
        ref.read(ItemProvider.notifier).add("naincy");
      }),

    );
  }
}



















// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:riverpod_practise/search_provider.dart';
//
//
// final count=StateProvider<int>(
//     (ref){
//       return 0;
//     }
// );
//
// final swit=StateProvider<bool>((ref){
//   return false;
// });
//
// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context,WidgetRef ref) {
//     return Scaffold(
//       body:Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//          Consumer(builder: (context,ref,child){
//            final t=ref.watch(count);
//            return  Center(child: Text(t.toString()));
//          }
//
//           ),
//
//           Consumer(builder: (context,ref,child){
//             final s=ref.watch(swit);
//             return Switch(value: s, onChanged: (value){
//               ref.read(swit.notifier).state=true;
//             });
//           }),
//           SizedBox(height: 30,),
//           Consumer(builder: (context,ref,child){
//             return  TextField(onChanged: (value){
//               ref.read(Search.notifier).search(value);
//             });
//           }),
//           SizedBox(height: 30,),
//           Consumer(builder: (context,ref,child){
//             final s=ref.watch(Search);
//             return Switch(value:s.isChange, onChanged: (value){
//               ref.read(Search.notifier).onChanged(value);
//             });
//           }),
//           FloatingActionButton(onPressed: (){
//             ref.read(count.notifier).state++;
//           },child: Text("+"),)
//         ],
//       )
//     );
//   }
// }
//
// // class HomeScreen extends ConsumerStatefulWidget {
// //   const HomeScreen({super.key});
// //
// //   @override
// //   ConsumerState<HomeScreen> createState() => _HomeScreenState();
// // }
// //
// // class _HomeScreenState extends ConsumerState<HomeScreen> {
// //   @override
// //   Widget build(BuildContext context) {
// //     final t=ref.watch(txt);
// //     return Scaffold(body: Center(child: Text(t),));
// //   }
// // }
// //
//
//
//
// // final msg=Provider<String>((ref){
// //   return "Hi Everyonre";
// // });
// //
// // final counter=StateProvider<int>((ref){
// //   return 0;
// // });
// //
// // final swit=StateProvider<bool>((ref){
// //   return false;
// // });
// //
// //
// // class HomeScreen extends ConsumerWidget {
// //   const HomeScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context,WidgetRef ref) {
// //     print("object");
// //     return Scaffold(
// //
// //       body:Column(mainAxisAlignment: MainAxisAlignment.center,
// //         crossAxisAlignment: CrossAxisAlignment.center,
// //         children: [
// //           Center(child:
// //           Consumer(
// //             builder: (context,ref,child){
// //               final c=ref.watch(counter);
// //               return Text(c.toString());
// //             },
// //
// //           )
// //           ),
// //           Consumer(builder:(context,ref,child){
// //             final s=ref.watch(swit);
// //            return  Row(
// //              children: [
// //               Switch(value: s, onChanged: (value){
// //                 ref.read(swit.notifier).state=value;
// //               })
// //              ],
// //            );
// //           })
// //         ],
// //       ),
// //       floatingActionButton: ElevatedButton(onPressed: (){
// //         ref.read(counter.notifier).state++;
// //       }, child: Text("+")),
// //     );
// //   }
// // }
// //
// //
// //
// // //
// // // class HomeScreen extends ConsumerStatefulWidget {
// // //   const HomeScreen({super.key});
// // //
// // //   @override
// // //   ConsumerState<HomeScreen> createState() => _HomeScreenState();
// // // }
// // //
// // // class _HomeScreenState extends ConsumerState<HomeScreen> {
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final ms=ref.watch(msg);
// // //     return Scaffold(body: Center(
// // //       child: Text(ms),
// // //     ),);
// // //   }
// // // }
