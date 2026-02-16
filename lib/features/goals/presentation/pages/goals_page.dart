import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/config/app_theme.dart';
import '../providers/goals_provider.dart';
import '../../../gamification/presentation/providers/gamification_provider.dart';
import '../../../gamification/presentation/providers/currency_provider.dart';
import '../../data/models/goal.dart';
import '../../../gamification/data/models/achievement.dart';

class GoalsPage extends ConsumerStatefulWidget {
  const GoalsPage({super.key});

  @override
  ConsumerState<GoalsPage> createState() => _GoalsPageState();
}

class _GoalsPageState extends ConsumerState<GoalsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(goalsProvider.notifier).loadGoals();
      ref.read(gamificationProvider.notifier).initialize();
    });
  }

  void _showAddGoalDialog() {
    final titleController = TextEditingController();
    final hoursController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Yeni Hedef Ekle', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Hedef Adı'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: hoursController,
              decoration: const InputDecoration(labelText: 'Hedeflenen Süre (Saat)'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              final title = titleController.text.trim();
              final hours = int.tryParse(hoursController.text.trim()) ?? 0;
              if (title.isNotEmpty && hours > 0) {
                ref.read(goalsProvider.notifier).addGoal(title, hours);
                Navigator.pop(context);
              }
            },
            child: const Text('Ekle'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final goals = ref.watch(goalsProvider);
    final allAchievements = ref.watch(gamificationProvider);
    final coins = ref.watch(currencyProvider);

    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        title: Text(
          'Hedeflerim & Başarılar',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: AppTheme.textDark),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          if (orientation == Orientation.portrait) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCurrencyCard(coins),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Rozetlerim'),
                  const SizedBox(height: 12),
                  _AchievementsGrid(achievements: allAchievements),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSectionTitle('Hedeflerim'),
                      IconButton(
                        onPressed: _showAddGoalDialog,
                        icon: const Icon(Icons.add_circle, color: AppTheme.primaryRed),
                        tooltip: 'Yeni Hedef Ekle',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (goals.isEmpty)
                    _buildEmptyGoalsMessage()
                  else
                    _buildGoalsList(goals),
                ],
              ),
            );
          } else {
            // Landscape Layout
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column: Currency & Achievements
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildCurrencyCard(coins),
                        const SizedBox(height: 24),
                        _buildSectionTitle('Rozetlerim'),
                        const SizedBox(height: 12),
                        _AchievementsGrid(achievements: allAchievements),
                      ],
                    ),
                  ),
                ),
                // Right Column: Goals
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildSectionTitle('Hedeflerim'),
                            IconButton(
                              onPressed: _showAddGoalDialog,
                              icon: const Icon(Icons.add_circle, color: AppTheme.primaryRed),
                              tooltip: 'Yeni Hedef Ekle',
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (goals.isEmpty)
                          _buildEmptyGoalsMessage()
                        else
                          _buildGoalsGrid(goals),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppTheme.textDark,
      ),
    );
  }

  Widget _buildCurrencyCard(int coins) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryRed,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryRed.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.monetization_on_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Toplam Kazanç',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
              Text(
                '$coins PomoCoin',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildEmptyGoalsMessage() {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Center(
        child: Text(
          'Henüz bir hedef eklemedin.\nBugün büyük bir şeye başla!',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(color: AppTheme.textLight),
        ),
      ),
    );
  }

  Widget _buildGoalsList(List<Goal> goals) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: goals.length,
      itemBuilder: (context, index) {
        final goal = goals[index];
        return _GoalCard(
          goal: goal,
          onDelete: () => ref.read(goalsProvider.notifier).deleteGoal(goal),
        );
      },
    );
  }

  Widget _buildGoalsGrid(List<Goal> goals) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.2, // Flatter cards
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: goals.length,
      itemBuilder: (context, index) {
        final goal = goals[index];
        return _GoalCard(
          goal: goal,
          onDelete: () => ref.read(goalsProvider.notifier).deleteGoal(goal),
        );
      },
    );
  }
} // End of _GoalsPageState

class _AchievementsGrid extends StatelessWidget {
// ... existing code ...
  final List<Achievement> achievements;

  const _AchievementsGrid({required this.achievements});

  @override
  Widget build(BuildContext context) {
    if (achievements.isEmpty) return const SizedBox.shrink();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8, // Taller items
      ),
      itemCount: achievements.length,
      itemBuilder: (context, index) {
        final achievement = achievements[index];
        return Tooltip(
          message: achievement.description,
          child: Container(
            decoration: BoxDecoration(
              color: achievement.isUnlocked ? Colors.amber[50] : Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: achievement.isUnlocked ? Colors.amber : Colors.grey[300]!,
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  achievement.iconData,
                  size: 32,
                  color: achievement.isUnlocked ? Colors.amber[700] : Colors.grey,
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    achievement.title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: achievement.isUnlocked ? AppTheme.textDark : AppTheme.textLight,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GoalCard extends StatelessWidget {
  final Goal goal;
  final VoidCallback onDelete;

  const _GoalCard({required this.goal, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    goal.title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: AppTheme.textDark,
                    ),
                  ),
                ),
                if (goal.isCompleted)
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20, color: Colors.grey),
                  onPressed: onDelete,
                ),
              ],
            ),
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: goal.progress,
                backgroundColor: Colors.grey[200],
                color: goal.isCompleted ? Colors.green : AppTheme.primaryRed,
                minHeight: 10,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${(goal.currentMinutes / 60).toStringAsFixed(1)} / ${(goal.targetMinutes / 60).toStringAsFixed(0)} Saat',
                  style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textLight),
                ),
                Text(
                  '%${(goal.progress * 100).toInt()}',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
