import 'package:flutter/material.dart';
import 'package:newsapp/api/http/api_manager.dart';

class errorWidegt extends StatelessWidget {
  final String errorMassage;
  final VoidCallback Buttonfun;
   errorWidegt({super.key , required this.errorMassage , required this.Buttonfun});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          errorMassage,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        ElevatedButton(
          onPressed:Buttonfun,
          child: Text(
            'Try agin',
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ),
      ],
    );;
  }
}
