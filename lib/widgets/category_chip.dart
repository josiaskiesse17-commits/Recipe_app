import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {

final String text;

const CategoryChip({
super.key,
required this.text
});


@override
Widget build(BuildContext context){

return Chip(
label: Text(text),
);

}

}