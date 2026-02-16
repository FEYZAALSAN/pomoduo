import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/daily_task.dart';
import '../providers/daily_tasks_provider.dart';
import '../../../../core/config/app_theme.dart';

/// Günlük yapılacaklar listesi: ekleme, süre, tamamlanınca tik.
class DailyTodoList extends ConsumerStatefulWidget {
  const DailyTodoList({super.key});

  @override
  ConsumerState<DailyTodoList> createState() => _DailyTodoListState();
}

class _DailyTodoListState extends ConsumerState<DailyTodoList> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  int _newTaskDuration = 25;

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(todayTasksProvider);
    final notifier = ref.read(todayTasksProvider.notifier);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Günlük yapılacaklar',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 8),
          // Mevcut görevler (kısa liste, en fazla 4 satır görünür)
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 180),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return _TaskRow(
                  task: task,
                  onToggle: () => notifier.toggleCompleted(task),
                  onDelete: () => notifier.deleteTask(task),
                );
              },
            ),
          ),
          // Yeni görev ekleme satırı (taşma olmaması için kompakt)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.textDark,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Yapılacak ekle...',
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 13,
                      color: AppTheme.textLight.withValues(alpha: 0.7),
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 0,
                      vertical: 8,
                    ),
                    border: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppTheme.textLight.withValues(alpha: 0.3),
                        width: 0.5,
                      ),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppTheme.textLight.withValues(alpha: 0.3),
                        width: 0.5,
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: const BorderSide(
                        color: AppTheme.primaryRed,
                        width: 1,
                      ),
                    ),
                  ),
                  onSubmitted: (text) {
                    if (text.trim().isNotEmpty) {
                      notifier.addTask(text.trim(), _newTaskDuration);
                      _controller.clear();
                    }
                  },
                ),
              ),
              const SizedBox(width: 4),
              // Süre seçici (dk) - dar alan
              SizedBox(
                width: 42,
                child: DropdownButtonFormField<int>(
                  value: _newTaskDuration.clamp(1, 60),
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    border: OutlineInputBorder(),
                  ),
                  style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textDark),
                  isExpanded: true,
                  items: [15, 25, 30, 45, 60]
                      .map((m) => DropdownMenuItem(value: m, child: Text('$m')))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _newTaskDuration = v);
                  },
                ),
              ),
              const SizedBox(width: 2),
              IconButton(
                icon: const Icon(Icons.add_circle_outline, size: 22),
                color: AppTheme.primaryRed,
                onPressed: () {
                  final text = _controller.text.trim();
                  if (text.isEmpty) return;
                  notifier.addTask(text, _newTaskDuration);
                  _controller.clear();
                },
                style: IconButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(36, 36),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  final DailyTask task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Checkbox(
            value: task.completed,
            onChanged: (_) => onToggle(),
            activeColor: AppTheme.primaryRed,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
          Expanded(
            child: Text(
              task.title,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: task.completed
                    ? AppTheme.textLight
                    : AppTheme.textDark,
                decoration: task.completed
                    ? TextDecoration.lineThrough
                    : null,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '${task.durationMinutes} dk',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: AppTheme.textLight,
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.close,
              size: 18,
              color: AppTheme.textLight,
            ),
            onPressed: onDelete,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          ),
        ],
      ),
    );
  }
}
