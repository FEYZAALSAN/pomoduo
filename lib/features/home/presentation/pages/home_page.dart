import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../pomodoro/presentation/widgets/minimal_circular_timer.dart';
import '../../../pomodoro/presentation/widgets/minimal_timer_button.dart';
import '../../../pomodoro/presentation/widgets/minimal_duration_slider.dart';
import '../../../pomodoro/presentation/widgets/daily_todo_list.dart';
import '../../../pomodoro/presentation/widgets/confetti_success_dialog.dart';
import '../../../pomodoro/presentation/widgets/encouragement_snackbar.dart';
import '../../../pomodoro/presentation/providers/timer_provider.dart';
import '../../../pomodoro/presentation/providers/timer_state.dart';
import '../../../pomodoro/presentation/providers/duration_provider.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../../../settings/presentation/providers/settings_provider.dart';
import '../../../../core/config/app_theme.dart';
import '../../../gamification/presentation/providers/gamification_provider.dart';
import '../../../gamification/presentation/widgets/achievement_dialog.dart';
import '../../../sounds/data/services/audio_service.dart';
import '../../../sounds/presentation/widgets/sound_selection_sheet.dart';
import '../../../../core/constants/asset_placeholders.dart';
import '../../../chain/presentation/widgets/chain_tracker_view.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  bool _hasShownSuccessDialog = false;
  bool _wasRunningBeforePause = false;
  bool _hasSyncedDurationFromSettings = false;

  @override
  Widget build(BuildContext context) {
    // Ayarlardan çalışma süresini ilk yüklemede senkronize et
    ref.listen(settingsNotifierProvider, (prev, next) {
      next.whenData((settings) {
        if (!_hasSyncedDurationFromSettings) {
          _hasSyncedDurationFromSettings = true;
          ref.read(selectedDurationProvider.notifier).setDuration(settings.workDurationMinutes);
        }
      });
    });

    // Başarım (Achievement) dinleyicisi
    ref.listen(gamificationProvider, (previous, next) {
      if (previous == null) return;
      
      // Yeni kazanılan rozetleri bul
      final newAchievements = next.where((n) {
        final p = previous.firstWhere((old) => old.id == n.id, orElse: () => n);
        return n.isUnlocked && !p.isUnlocked;
      }).toList();

      if (newAchievements.isNotEmpty) {
        // İlk bulunanı göster (dialog yığını olmasın diye tek tek gösterebiliriz veya sırayla)
        // Şimdilik en son kazanılanı gösterelim
        final achievement = newAchievements.first;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => AchievementDialog(
              achievement: achievement,
              onDismiss: () => Navigator.of(context).pop(),
            ),
          );
        });
      }
    });

    // Timer state değişikliklerini dinle
    ref.listen<TimerModel>(timerNotifierProvider, (previous, next) {
      final prevState = previous?.state;
      final nextState = next.state;

      // Çalışma tamamlandığında: otomatik mola kapalıysa dialog göster
      if (prevState != TimerState.completed &&
          nextState == TimerState.completed &&
          !_hasShownSuccessDialog) {
        ref.read(settingsNotifierProvider).whenData((settings) {
          if (!settings.autoBreakEnabled) {
            _hasShownSuccessDialog = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (ref.read(timerNotifierProvider).state == TimerState.completed) {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) => ConfettiSuccessDialog(
                    onDismiss: () {
                      _hasShownSuccessDialog = false;
                    },
                  ),
                );
              }
            });
          }
        });
      }

      // Mola bittiğinde snackbar
      if (prevState == TimerState.breakRunning && nextState == TimerState.idle) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Mola bitti. Yeni bir pomodoro başlatabilirsin.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: Colors.white,
                ),
              ),
              backgroundColor: AppTheme.primaryRed,
              behavior: SnackBarBehavior.floating,
            ),
          );
        });
      }

      // Timer pause edildiğinde flag'i set et
      if (prevState == TimerState.running && nextState == TimerState.paused) {
        _wasRunningBeforePause = true;
      }

      // Timer pause'dan idle'a geçtiğinde (reset edildiğinde) teselli mesajı göster
      if (prevState == TimerState.paused &&
          nextState == TimerState.idle &&
          _wasRunningBeforePause) {
        _wasRunningBeforePause = false;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showEncouragementSnackBar(context, ref);
        });
      }

      // Timer resetlendiğinde flag'leri sıfırla
      if (nextState == TimerState.idle || nextState == TimerState.running) {
        if (prevState == TimerState.completed) {
          _hasShownSuccessDialog = false;
        }
        _wasRunningBeforePause = false;
      }
    });
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => const ChainTrackerView(),
            );
          },
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.primaryRed.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.link, 
              color: AppTheme.primaryRed,
              size: 20,
            ),
          ),
          tooltip: 'Zinciri Kırma',
        ),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  height: 24,
                  width: 24,
                ),
                const SizedBox(width: 8),
                const Text('Pomoduo'),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              DateFormat('d MMMM yyyy, EEEE', 'tr_TR').format(DateTime.now()),
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppTheme.textLight,
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppTheme.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.music_note_outlined),
            tooltip: 'Odaklanma Sesleri',
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true, // Allow full height control if needed
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                builder: (context) {
                  return DraggableScrollableSheet(
                    initialChildSize: 0.6,
                    minChildSize: 0.4,
                    maxChildSize: 0.8,
                    expand: false,
                    builder: (context, scrollController) {
                      return const SoundSelectionSheet();
                    },
                  );
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SettingsPage(),
                ),
              );
              // Ayarlardan dönünce çalışma süresini senkronize et
              ref.read(settingsNotifierProvider).whenData((settings) {
                ref.read(selectedDurationProvider.notifier).setDuration(settings.workDurationMinutes);
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            if (orientation == Orientation.portrait) {
              return Column(
                children: [
                  const Spacer(flex: 1),
                  const DailyTodoList(),
                  const Spacer(flex: 2),
                  const MinimalCircularTimer(),
                  const Spacer(flex: 2),
                  const MinimalDurationSlider(),
                  const Spacer(flex: 1),
                  const MinimalTimerButton(),
                  const SizedBox(height: 24),
                ],
              );
            } else {
              // Landscape Layout - Compacter UI for landscape
              return Row(
                children: [
                  // Left side: Smaller Timer
                  const Expanded(
                    flex: 4, // 4/9 of width
                    child: Center(
                      child: SingleChildScrollView(
                        child: MinimalCircularTimer(size: 160), // Even smaller timer
                      ),
                    ),
                  ),
                  // Right side: Controls and List
                  Expanded(
                    flex: 5, // 5/9 of width
                    child: Center( // Center vertically
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        child: ConstrainedBox(
                           constraints: const BoxConstraints(maxWidth: 360), // Limit width further
                           child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Limited height for todo list to prevent scrolling issues
                              const SizedBox(
                                height: 120, // Reduced height
                                child: DailyTodoList(),
                              ),
                              const SizedBox(height: 8), // Reduced spacing
                              const MinimalDurationSlider(),
                              const SizedBox(height: 12), // Reduced spacing
                              const MinimalTimerButton(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
