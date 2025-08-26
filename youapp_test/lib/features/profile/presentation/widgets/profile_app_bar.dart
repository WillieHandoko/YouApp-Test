import 'package:flutter/material.dart';

class ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfileAppBar({
    super.key,
    required this.username,
    this.onBackToLogin,
    this.onMenu,
  });

  final String username;
  final VoidCallback? onBackToLogin; // <- important
  final VoidCallback? onMenu;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            TextButton.icon(
              onPressed: onBackToLogin ?? () => Navigator.maybePop(context),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
              label: const Text('Back'),
              style: TextButton.styleFrom(
                foregroundColor: cs.onSurface,
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
            ),
            const Spacer(),
            Text(username, style: const TextStyle(fontWeight: FontWeight.w600)),
            const Spacer(),
            IconButton(icon: const Icon(Icons.more_horiz_rounded), onPressed: onMenu),
          ],
        ),
      ),
    );
  }
}

