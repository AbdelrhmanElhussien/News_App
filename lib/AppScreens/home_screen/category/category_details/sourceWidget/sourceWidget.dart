import 'package:flutter/material.dart';
import 'package:newsapp/AppScreens/home_screen/News/newsWidget.dart';
import 'package:newsapp/AppScreens/home_screen/category/category_details/sourceWidget/sourceTab.dart';

import 'package:newsapp/model/sources_response.dart';


class sourcewidget extends StatefulWidget {
  final List<Source> sourceList;


   sourcewidget({super.key , required this.sourceList});

  @override
  State<sourcewidget> createState() => _sourcewidgetState();
}

class _sourcewidgetState extends State<sourcewidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {

    return DefaultTabController(
        length: widget.sourceList.length,
        child: Column(
          children: [
            TabBar(
              indicatorColor: Theme.of(context).dividerColor,
              tabAlignment: TabAlignment.start,
              dividerColor: Colors.transparent,
              onTap: (index) {
               selectedIndex = index;
               setState(() {
                 
               });
              },
              isScrollable: true,
                tabs: widget.sourceList.map((source) {
                  return sourceTab(
                      source: source,
                      isSelected: selectedIndex == widget.sourceList.indexOf(source));
                },).toList()
            ),
            Expanded(child: newswidget(source: widget.sourceList[selectedIndex]))
          ],
        )
    );
  }
}
