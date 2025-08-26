import 'package:get/get.dart';
import '../../../../../data/models/profile.dart';
import '../../../../../data/repositories/profile_repository.dart';

class ProfileController extends GetxController {
  ProfileController(this._repo);
  final ProfileRepository _repo;

  final profile = Rxn<ProfileModel>();
  final loading = false.obs;

  Future<void> load() async {
    loading(true);
    try { profile.value = await _repo.getMyProfile(); }
    catch (_) {} finally { loading(false); }
  }

  Future<void> submit(ProfileModel data) async {
    // if no profile yet, create; else update
    if (profile.value == null) {
      profile.value = await _repo.createProfile(data);
    } else {
      profile.value = await _repo.updateProfile(data);
    }
  }

  // convenience setters used by edit pages
  void setInterests(List<String> v) {
    final p = profile.value ?? ProfileModel(interests: []);
    profile.value = ProfileModel(
      id: p.id,
      displayName: p.displayName,
      gender: p.gender,
      birthday: p.birthday,
      westernZodiac: p.westernZodiac,
      chineseZodiac: p.chineseZodiac,
      heightCm: p.heightCm,
      weightKg: p.weightKg,
      interests: v,
      avatarUrl: p.avatarUrl,
      bannerUrl: p.bannerUrl,
    );
  }
}