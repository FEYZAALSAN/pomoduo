import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../../core/config/app_theme.dart';
import '../providers/chain_provider.dart';
import '../widgets/spiral_chain_painter.dart';
import '../../domain/models/chain_goal.dart';
import '../dialogs/create_chain_dialog.dart';

class ChainTrackerView extends ConsumerWidget {
  const ChainTrackerView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chains = ref.watch(chainProvider);
    final activeChain = chains.isNotEmpty ? chains.first : null;

    if (activeChain == null) {
      return _buildEmptyState(context);
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(context, activeChain, ref),
          const SizedBox(height: 24),
          _buildSpiralTracker(context, activeChain, ref),
          const SizedBox(height: 24),
          _buildActionButtons(context, activeChain, ref),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.link, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            'Zinciri Kırma',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Yeni bir alışkanlık kazanmak için hemen bir hedef belirle.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: AppTheme.textLight,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
               showDialog(
                context: context, 
                builder: (c) => const CreateChainDialog()
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryRed,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              'Hedef Oluştur',
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ChainGoal chain, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              chain.title,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppTheme.textDark,
              ),
            ),
            Text(
              '${chain.currentStreak} Gün Zincir',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: AppTheme.primaryRed,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: () {
            // Delete confirmation
            showDialog(
              context: context, 
              builder: (c) => AlertDialog(
                title: const Text('Hedefi Sil'),
                content: const Text('Bu hedefi silmek istediğine emin misin?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(c),
                    child: const Text('İptal'),
                  ),
                  TextButton(
                    onPressed: () {
                      ref.read(chainProvider.notifier).deleteChain(chain.id);
                      Navigator.pop(c);
                    },
                    child: const Text('Sil', style: TextStyle(color: Colors.red)),
                  ),
                ],
              )
            );
          },
          icon: const Icon(Icons.delete_outline, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildSpiralTracker(BuildContext context, ChainGoal chain, WidgetRef ref) {
    // We need to calculate size dynamically or give a fixed size
    return SizedBox(
      height: 300,
      width: double.infinity,
      child: CustomPaint(
        painter: SpiralChainPainter(
          totalDays: chain.totalDays,
          completedDates: chain.completedDates,
          startDate: chain.startDate,
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, ChainGoal chain, WidgetRef ref) {
    final isTodayCompleted = chain.isDayCompleted(DateTime.now());
    
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
           ref.read(chainProvider.notifier).toggleDay(chain.id, DateTime.now());
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isTodayCompleted ? Colors.green : AppTheme.primaryRed,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(
          isTodayCompleted ? 'Bugün Tamamlandı! 🎉' : 'Bugünü Tamamla',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
