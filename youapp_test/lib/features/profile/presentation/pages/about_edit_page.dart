import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // add image_picker to pubspec
import '../../../../core/theme/app_colors.dart';
import '../../../../ui/widgets/section_card.dart';
import '../../domain/entities/profile.dart';
import '../viewmodels/profile_view_model.dart';

class AboutEditPage extends StatefulWidget {
  const AboutEditPage({super.key});

  @override
  State<AboutEditPage> createState() => _AboutEditPageState();
}

class _AboutEditPageState extends State<AboutEditPage> {
  // In real app you'd get the shared VM via provider/getit/getx.
  // For this sample we keep a singleton-ish temp reference.
  static final ProfileViewModel _vm = ProfileViewModel(); // replace with your DI

  final nameC = TextEditingController();
  final heightC = TextEditingController();
  final weightC = TextEditingController();
  String? gender;
  DateTime? birth;
  String? avatarPath;

  @override
  void initState() {
    super.initState();
    final p = _vm.profile;
    nameC.text = p.displayName ?? '';
    heightC.text = p.heightCm?.toStringAsFixed(0) ?? '';
    weightC.text = p.weightKg?.toStringAsFixed(0) ?? '';
    gender = p.gender;
    birth = p.birthday;
    avatarPath = p.avatarPath;
  }

  @override
  void dispose() { nameC.dispose(); heightC.dispose(); weightC.dispose(); super.dispose(); }

  Future<void> _pickImage() async {
    try {
      final x = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 85);
      if (x != null) setState(() => avatarPath = x.path);
    } catch (_) {}
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final init = birth ?? DateTime(now.year - 20, now.month, now.day);
    final d = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: now,
      initialDate: init,
      builder: (ctx, child) => Theme(data: Theme.of(ctx), child: child!),
    );
    if (d != null) setState(() => birth = d);
  }

  void _save() {
    final h = double.tryParse(heightC.text.trim());
    final w = double.tryParse(weightC.text.trim());
    final p = Profile(
      displayName: nameC.text.trim().isEmpty ? null : nameC.text.trim(),
      gender: gender,
      birthday: birth,
      heightCm: h,
      weightKg: w,
      avatarPath: avatarPath,
    );
    _vm.setProfile(_vm.profile); // ensure object exists
    _vm.upsertBasics(
      displayName: p.displayName,
      gender: p.gender,
      birthday: p.birthday,
      heightCm: p.heightCm,
      weightKg: p.weightKg,
    );
    if (avatarPath != null) _vm.setAvatar(avatarPath!);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final hint = const TextStyle(color: AppColors.subText);

    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('Save & Update', style: TextStyle(fontWeight: FontWeight.w700)),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          SectionCard(
            title: 'About',
            onEdit: null,
            child: Column(
              children: [
                // image + "Add image"
                Row(
                  children: [
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: 64, height: 64,
                        decoration: BoxDecoration(
                          color: const Color(0xFF101A1F),
                          borderRadius: BorderRadius.circular(14),
                          image: avatarPath == null ? null : DecorationImage(
                            image: FileImage(File(avatarPath!)), fit: BoxFit.cover),
                        ),
                        child: avatarPath == null
                            ? const Center(child: Icon(Icons.add, size: 28))
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text('Add image', style: TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
                const SizedBox(height: 16),

                _row('Display name:', TextField(
                  controller: nameC,
                  decoration: const InputDecoration(hintText: 'Enter name'),
                )),
                const SizedBox(height: 12),

                _row('Gender:', DropdownButtonFormField<String>(
                  value: gender,
                  items: const ['Male','Female','Other']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => setState(() => gender = v),
                  decoration: const InputDecoration(hintText: 'Select Gender', suffixIcon: Icon(Icons.arrow_drop_down)),
                )),
                const SizedBox(height: 12),

                _row('Birthday:', InkWell(
                  onTap: _pickDate,
                  borderRadius: BorderRadius.circular(12),
                  child: IgnorePointer(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'DD MM YYYY',
                        suffixIcon: const Icon(Icons.calendar_month_outlined),
                      ),
                      controller: TextEditingController(
                        text: birth == null
                          ? ''
                          : '${_dd(birth!.day)} ${_dd(birth!.month)} ${birth!.year}',
                      ),
                    ),
                  ),
                )),
                const SizedBox(height: 12),

                // Display-only derived fields (disabled)
                _row('Horoscope:', TextField(
                  enabled: false,
                  decoration: InputDecoration(
                    hintText: _vm.profile.westernZodiac ?? '--', hintStyle: hint,
                  ),
                )),
                const SizedBox(height: 12),

                _row('Zodiac:', TextField(
                  enabled: false,
                  decoration: InputDecoration(
                    hintText: _vm.profile.chineseZodiac ?? '--', hintStyle: hint,
                  ),
                )),
                const SizedBox(height: 12),

                _row('Height:', TextField(
                  controller: heightC,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(hintText: 'Add height', suffixText: 'cm'),
                )),
                const SizedBox(height: 12),

                _row('Weight:', TextField(
                  controller: weightC,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(hintText: 'Add weight', suffixText: 'kg'),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, Widget field) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 120,
          child: Text(label, style: const TextStyle(color: AppColors.subText)),
        ),
        Expanded(child: field),
      ],
    );
  }

  String _dd(int n) => n < 10 ? '0$n' : '$n';
}
