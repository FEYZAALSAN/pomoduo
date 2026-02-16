import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/today_record_provider.dart';
import '../../../../core/config/app_theme.dart';

class PomodoroProgressIndicator extends ConsumerWidget {
  const PomodoroProgressIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayRecordAsync = ref.watch(todayRecordProvider);

    return todayRecordAsync.when(
      data: (record) {
        final completed = record?.completedPomodoros ?? 0;
        final target = record?.targetPomodoros ?? 4;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: AppTheme.lightGray,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Bugün: ',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(width: 8),
              ...List.generate(
                target,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    Icons.circle,
                    size: 20,
                    color: index < completed
                        ? AppTheme.primaryRed
                        : Colors.grey[300],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '$completed / $target',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryRed,
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox(
        height: 50,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Text(
          'Hata: $error',
          style: const TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}

