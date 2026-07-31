class  Item{
 final String name;
 final bool  favourite;
 final int id;

 Item({ required this.name, required this.favourite, required this.id});


 Item copyWith({
  String? name,
  bool?  favourite,
  int? id
}){
   return Item(
     name:name??this.name,
     favourite:favourite??this.favourite,
     id:id??this.id
   );
 }



}
