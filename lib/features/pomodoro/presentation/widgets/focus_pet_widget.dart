import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/focus_pet_provider.dart';
import '../../../../core/config/app_theme.dart';

/// Focus Pet widget - timer durumuna göre emoji gösterir
class FocusPetWidget extends ConsumerWidget {
  const FocusPetWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emoji = ref.watch(focusPetEmojiProvider);
    final status = ref.watch(focusPetStatusProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Büyük emoji
        Text(
          emoji,
          style: const TextStyle(
            fontSize: 48,
          ),
        ),
        const SizedBox(height: 8),
        // Durum metni
        Text(
          status,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w300,
            color: AppTheme.textLight,
          ),
        ),
      ],
    );
  }
}







