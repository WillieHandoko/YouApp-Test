import 'package:flutter/foundation.dart';
import 'package:youapp_test/features/profile/domain/entities/profile.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({
    String? banner,
    Profile? initial,
    List<String>? interests,
  })  : _bannerText = banner ?? '@username,',
        _profile = initial ?? Profile(),
        _interests = interests ?? [];

  String _bannerText;
  Profile _profile;
  final List<String> _interests;

  String get bannerText => _bannerText;
  Profile get profile => _profile;
  List<String> get interests => List.unmodifiable(_interests);

  void setBanner(String v) { _bannerText = v; notifyListeners(); }
  void setProfile(Profile p) { _profile = p; notifyListeners(); }
  void setAvatar(String path) { _profile.avatarPath = path; notifyListeners(); }

  void upsertBasics({
    String? displayName,
    String? gender,
    DateTime? birthday,
    double? heightCm,
    double? weightKg,
  }) {
    _profile.displayName = displayName ?? _profile.displayName;
    _profile.gender = gender ?? _profile.gender;
    _profile.birthday = birthday ?? _profile.birthday;
    _profile.heightCm = heightCm ?? _profile.heightCm;
    _profile.weightKg = weightKg ?? _profile.weightKg;
    _profile.westernZodiac = _profile.birthday == null ? null : _calcWesternZodiac(_profile.birthday!);
    _profile.chineseZodiac = _profile.birthday == null ? null : _calcChineseZodiac(_profile.birthday!.year);
    notifyListeners();
  }

  void setInterests(List<String> values) {
    _interests..clear()..addAll(values.where((e) => e.trim().isNotEmpty).map((e) => e.trim()));
    notifyListeners();
  }
  void addInterest(String v) { if (v.trim().isEmpty) return; _interests.add(v.trim()); notifyListeners(); }
  void removeInterest(String v) { _interests.remove(v); notifyListeners(); }

  int? get age {
    final b = _profile.birthday;
    if (b == null) return null;
    final now = DateTime.now();
    var a = now.year - b.year;
    if (now.month < b.month || (now.month == b.month && now.day < b.day)) a--;
    return a;
  }

  static String _calcWesternZodiac(DateTime d) {
    final m = d.month, day = d.day;
    if      ((m==3  && day>=21) || (m==4 && day<=19)) return 'Aries';
    else if ((m==4  && day>=20) || (m==5 && day<=20)) return 'Taurus';
    else if ((m==5  && day>=21) || (m==6 && day<=20)) return 'Gemini';
    else if ((m==6  && day>=21) || (m==7 && day<=22)) return 'Cancer';
    else if ((m==7  && day>=23) || (m==8 && day<=22)) return 'Leo';
    else if ((m==8  && day>=23) || (m==9 && day<=22)) return 'Virgo';
    else if ((m==9  && day>=23) || (m==10&& day<=22)) return 'Libra';
    else if ((m==10 && day>=23) || (m==11&& day<=21)) return 'Scorpio';
    else if ((m==11 && day>=22) || (m==12&& day<=21)) return 'Sagittarius';
    else if ((m==12 && day>=22) || (m==1 && day<=19)) return 'Capricorn';
    else if ((m==1  && day>=20) || (m==2 && day<=18)) return 'Aquarius';
    else return 'Pisces';
  }

  static String _calcChineseZodiac(int year) {
    const animals = ['Rat','Ox','Tiger','Rabbit','Dragon','Snake','Horse','Goat','Monkey','Rooster','Dog','Pig'];
    final idx = (year - 2008) % 12;
    return animals[(idx + 12) % 12];
  }
}