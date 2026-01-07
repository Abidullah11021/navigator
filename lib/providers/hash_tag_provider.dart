import 'package:flutter/foundation.dart';

class HashTagProvider extends ChangeNotifier {
  List<String> hashtags = [];
  String phrase = "";

  void addHashtag(String tag) {
    hashtags.add(tag);
    notifyListeners();
  }

  void removeHashtag(String tag) {
    hashtags.remove(tag);
    notifyListeners();
  }

  void updatePhrase(String text) {
    phrase = text;
    notifyListeners();
  }
}
