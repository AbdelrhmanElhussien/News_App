import 'package:flutter/material.dart';
import 'package:newsapp/api/http/api_manager.dart';
import 'package:newsapp/model/sources_response.dart';

class SourceViewModel extends ChangeNotifier {
  ///todo : hold data - handel logic
  List<Source>? sourceList;
  String? errorMessage;

  void getSources(String categoryId) async {
    sourceList = null;
    errorMessage = null;
    notifyListeners();
    try {
      var response = await ApiManager.getsources(categoryId);
      if (response.status == 'error') {
        errorMessage = response.massage;
      } else {
        sourceList = response.sources!;
        notifyListeners();
      }
    } catch (e) {
      errorMessage = e.toString();
    }
    notifyListeners();
  }
}
