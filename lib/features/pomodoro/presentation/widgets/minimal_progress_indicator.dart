import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/today_record_provider.dart';
import '../../../../core/config/app_theme.dart';

/// Minimal progress indicator - küçük domates ikonları
class MinimalProgressIndicator extends ConsumerWidget {
  const MinimalProgressIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayRecordAsync = ref.watch(todayRecordProvider);

    return todayRecordAsync.when(
      data: (record) {
        final completed = record?.completedPomodoros ?? 0;
        final target = record?.targetPomodoros ?? 4;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ...List.generate(
                target,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(
                    Icons.circle,
                    size: 12,
                    color: index < completed
                        ? AppTheme.primaryRed
                        : Colors.grey[300],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Text(
                '$completed / $target',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppTheme.textLight,
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (error, stack) => const SizedBox.shrink(),
    );
  }
}







