import 'dart:io';
import 'package:flutter/material.dart';
import 'package:youapp_test/core/navigation/app_routes.dart';
import 'package:youapp_test/core/theme/app_colors.dart';
import 'package:youapp_test/features/auth/profile/presentation/viewmodels/profile_view_model.dart';
import 'package:youapp_test/features/profile/presentation/widgets/chip_pill.dart';
import 'package:youapp_test/features/profile/presentation/widgets/profile_app_bar.dart';
import 'package:youapp_test/ui/widgets/editable_header_card.dart';
import 'package:youapp_test/ui/widgets/section_card.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.username});
  final String username;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final ProfileViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = ProfileViewModel(banner: '@johndoe,'); // initial banner
  }

  @override
  void dispose() { vm.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final hint = const TextStyle(color: AppColors.subText);

    return Scaffold(
      appBar: ProfileAppBar(
        username: widget.username,
        onBackToLogin: () =>
           Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false)
      ),
      body: AnimatedBuilder(
        animation: vm,
        builder: (_, __) {
          final p = vm.profile;
          return SafeArea(
            top: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                // Banner with overlay title & pills
                EditableHeaderCard(
                  height: 160,
                  onEdit: () => Navigator.pushNamed(context, AppRoutes.aboutEdit)
                      .then((_) => setState(() {})),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // background image (if any)
                      if ((p.avatarPath ?? '').isNotEmpty)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image(
                            image: FileImage(File(p.avatarPath!)),
                            fit: BoxFit.cover,
                          ),
                        ),
                      // overlay gradient for legibility
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [Color(0x99000000), Color(0x00000000)],
                          ),
                        ),
                      ),
                      // texts + chips
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                [
                                  p.displayName ?? '@johndoe',
                                  if (vm.age != null) ', ${vm.age}'
                                ].join(),
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                              ),
                              if ((p.gender ?? '').isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 2, bottom: 6),
                                  child: Text(p.gender!, style: const TextStyle(fontWeight: FontWeight.w500)),
                                ),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  if ((p.westernZodiac ?? '').isNotEmpty)
                                    ChipPill(p.westernZodiac!, icon: Icons.favorite_border),
                                  if ((p.chineseZodiac ?? '').isNotEmpty)
                                    ChipPill(p.chineseZodiac!, icon: Icons.pets_outlined),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // About section (read-only summary)
                SectionCard(
                  title: 'About',
                  onEdit: () => Navigator.pushNamed(context, AppRoutes.aboutEdit)
                      .then((_) => setState(() {})),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _kv('Birthday',
                          p.birthday == null
                              ? null
                              : '${_dd(p.birthday!.day)} / ${_dd(p.birthday!.month)} / ${p.birthday!.year}'
                                '${vm.age != null ? ' (Age ${vm.age})' : ''}'),
                      _kv('Horoscope', p.westernZodiac),
                      _kv('Zodiac', p.chineseZodiac),
                      _kv('Height', p.heightCm == null ? null : '${p.heightCm!.toStringAsFixed(0)} cm'),
                      _kv('Weight', p.weightKg == null ? null : '${p.weightKg!.toStringAsFixed(0)} kg'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Interest section
                SectionCard(
                  title: 'Interest',
                  onEdit: () => Navigator.pushNamed(context, AppRoutes.interestEdit)
                      .then((_) => setState(() {})),
                  child: vm.interests.isEmpty
                      ? Text('Add in your interest to find a better match', style: hint)
                      : Wrap(
                          spacing: 10, runSpacing: 10,
                          children: vm.interests.map((e) => ChipPill(e)).toList(),
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _kv(String k, String? v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text('$k:', style: const TextStyle(color: AppColors.subText)),
          ),
          Expanded(
            flex: 7,
            child: Text(
              v ?? '--',
              style: TextStyle(
                fontWeight: v == null ? FontWeight.w400 : FontWeight.w600,
                color: v == null ? AppColors.subText : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _dd(int n) => n < 10 ? '0$n' : '$n';
}
