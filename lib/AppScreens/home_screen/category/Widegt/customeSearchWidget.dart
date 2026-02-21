import 'package:flutter/material.dart';

class Customesearchwidget extends StatefulWidget {
  late TextEditingController searcheController;
   Customesearchwidget({super.key , required this.searcheController});

  @override
  State<Customesearchwidget> createState() => _CustomesearchwidgetState();
}

class _CustomesearchwidgetState extends State<Customesearchwidget> {
  final _searcheController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: (value) {
        setState(() {
          
        });
      },
      controller: _searcheController,
      autofocus: true,
      cursorColor: Colors.white,
      decoration: InputDecoration(
          hintText: 'Search',
          hoverColor: Colors.white,
          border:OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Colors.white,
              width: 2
            )
          ),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                  color: Colors.white,
                  width: 2
              )
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                  color: Colors.white,
                  width: 2
              )
          ),
          suffixIcon: Icon(Icons.search_rounded),

      ),
    );
  }
}
