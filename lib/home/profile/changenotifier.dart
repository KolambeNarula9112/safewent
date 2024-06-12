import 'package:flutter/foundation.dart';

class ContactVisibilityProvider with ChangeNotifier {
  bool _showContacts = false;

  bool get showContacts => _showContacts;

  void toggleShowContacts(bool value) {
    _showContacts = value;
    notifyListeners();
  }
}
