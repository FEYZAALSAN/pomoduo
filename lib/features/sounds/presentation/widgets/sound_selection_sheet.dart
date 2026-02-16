import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/sound.dart';
import '../../data/services/audio_service.dart';
import '../../data/repositories/sound_repository.dart';
import '../../../../core/config/app_theme.dart';

class SoundSelectionSheet extends ConsumerStatefulWidget {
  const SoundSelectionSheet({super.key});

  @override
  ConsumerState<SoundSelectionSheet> createState() => _SoundSelectionSheetState();
}

class _SoundSelectionSheetState extends ConsumerState<SoundSelectionSheet> {
  late final SoundRepository _soundRepository;
  List<Sound> _sounds = [];

  @override
  void initState() {
    super.initState();
    _soundRepository = SoundRepository();
    _sounds = _soundRepository.getSounds();
  }

  @override
  Widget build(BuildContext context) {
    final audioService = ref.watch(audioServiceProvider);
    final isMuted = audioService.volume == 0;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Odaklanma Sesleri',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark,
                ),
              ),
              IconButton(
                onPressed: () {
                   ref.read(audioServiceProvider).toggleMute();
                },
                icon: Icon(
                  isMuted ? Icons.volume_off : Icons.volume_up, 
                  color: isMuted ? Colors.grey : AppTheme.primaryRed
                ),
                tooltip: isMuted ? 'Sesi Aç' : 'Sessize Al',
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Volume Slider
          Row(
            children: [
              const Icon(Icons.volume_down, size: 20, color: AppTheme.textLight),
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppTheme.primaryRed,
                    inactiveTrackColor: AppTheme.primaryRed.withOpacity(0.2),
                    thumbColor: AppTheme.primaryRed,
                    overlayColor: AppTheme.primaryRed.withOpacity(0.1),
                  ),
                  child: Slider(
                    value: audioService.volume,
                    onChanged: (value) {
                      ref.read(audioServiceProvider).setVolume(value);
                    },
                  ),
                ),
              ),
              const Icon(Icons.volume_up, size: 20, color: AppTheme.textLight),
            ],
          ),
          
          const SizedBox(height: 24),
          
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCategorySection('Modlar', SoundCategory.mode, audioService.currentSound),
                  const SizedBox(height: 24),
                  _buildCategorySection('Doğa Sesleri', SoundCategory.nature, audioService.currentSound),
                  const SizedBox(height: 24),
                  _buildCategorySection('Ortam Sesleri', SoundCategory.ambience, audioService.currentSound),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection(String title, SoundCategory category, String? currentSoundPath) {
    final categorySounds = _sounds.where((s) => s.category == category).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.textLight,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: categorySounds.map((sound) {
            final isSelected = currentSoundPath == sound.assetPath;
            return InkWell(
              onTap: () {
                ref.read(audioServiceProvider).playSound(sound.assetPath);
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: (MediaQuery.of(context).size.width - 48 - 24) / 3, // 3 items per row approx
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primaryRed.withOpacity(0.1) : Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected ? AppTheme.primaryRed : Colors.grey[200]!,
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      sound.icon,
                      color: isSelected ? AppTheme.primaryRed : AppTheme.textLight,
                      size: 28,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      sound.name,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                        color: isSelected ? AppTheme.primaryRed : AppTheme.textDark,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
