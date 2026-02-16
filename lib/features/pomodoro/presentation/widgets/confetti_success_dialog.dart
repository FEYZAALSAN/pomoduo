import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/quotes_provider.dart';
import '../../../../core/config/app_theme.dart';

/// Başarı durumunda konfeti animasyonu ile gösterilen dialog
class ConfettiSuccessDialog extends ConsumerWidget {
  final VoidCallback onDismiss;

  const ConfettiSuccessDialog({
    super.key,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quote = ref.watch(successQuoteProvider);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Konfeti emoji
            const Text(
              '🎉',
              style: TextStyle(fontSize: 64),
            ),
            const SizedBox(height: 16),
            // Başlık
            Text(
              'Tebrikler!',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppTheme.primaryRed,
              ),
            ),
            const SizedBox(height: 16),
            // Motivasyon sözü
            Text(
              quote.text,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppTheme.textDark,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '— ${quote.author}',
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontStyle: FontStyle.italic,
                color: AppTheme.textLight,
              ),
            ),
            const SizedBox(height: 24),
            // Kapat butonu
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                onDismiss();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryRed,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Harika!',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

