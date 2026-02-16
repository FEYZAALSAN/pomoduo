import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/task_provider.dart';
import '../../../../core/config/app_theme.dart';

/// Görev girişi için minimal TextField ve etiket chips
class TaskInputField extends ConsumerStatefulWidget {
  const TaskInputField({super.key});

  @override
  ConsumerState<TaskInputField> createState() => _TaskInputFieldState();
}

class _TaskInputFieldState extends ConsumerState<TaskInputField> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    // Mevcut görevi yükle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currentTask = ref.read(currentTaskProvider);
      if (currentTask.isNotEmpty) {
        _controller.text = currentTask;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }


  void _onTextChanged(String text) {
    ref.read(currentTaskProvider.notifier).setTask(text);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 8.0),
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        onChanged: _onTextChanged,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w300,
          color: AppTheme.textDark,
        ),
        decoration: InputDecoration(
          hintText: 'Ne üzerinde çalışıyorsun?',
          hintStyle: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w300,
            color: AppTheme.textLight.withValues(alpha: 0.5),
          ),
          filled: false,
          border: UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppTheme.textLight.withValues(alpha: 0.2),
              width: 0.5,
            ),
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppTheme.textLight.withValues(alpha: 0.2),
              width: 0.5,
            ),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppTheme.primaryRed,
              width: 1,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 0,
            vertical: 8,
          ),
        ),
      ),
    );
  }
}


