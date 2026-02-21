import 'package:flutter/material.dart';
import 'package:newsapp/model/sources_response.dart';


class sourceTab extends StatelessWidget {
  final Source source;
  bool isSelected;
  sourceTab({super.key , required this.source , required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Text(source.name??'' ,
        style:isSelected
            ?Theme.of(context).textTheme.labelLarge
            :Theme.of(context).textTheme.labelSmall
    );
  }
}
