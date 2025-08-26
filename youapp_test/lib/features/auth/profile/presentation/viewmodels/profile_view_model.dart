import 'package:flutter/foundation.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({
    String? banner,
    String? about,
    String? interest,
  })  : _bannerText = banner ?? '@username,',
        _aboutText = about ?? '',
        _interestText = interest ?? '';

  String _bannerText;
  String _aboutText;
  String _interestText;

  String get bannerText => _bannerText;
  String get aboutText => _aboutText;
  String get interestText => _interestText;

  get age => null;

  get profile => null;

  get interests => null;

  void setBanner(String v) { _bannerText = v; notifyListeners(); }
  void setAbout(String v) { _aboutText = v; notifyListeners(); }
  void setInterest(String v) { _interestText = v; notifyListeners(); }
}
