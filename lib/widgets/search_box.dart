import 'package:flutter/material.dart';


class SearchBox extends StatelessWidget {

final Function(String) onChanged;


const SearchBox({
super.key,
required this.onChanged
});


@override
Widget build(BuildContext context){

return TextField(

decoration: const InputDecoration(
hintText: "Search recipe...",
prefixIcon: Icon(Icons.search),
),

onChanged:onChanged,

);

}

}