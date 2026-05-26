import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../core/models/task.dart';
import '../../core/providers/task_provider.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/floating_card.dart';

class TaskDetailsScreen extends ConsumerStatefulWidget {
  final Task task;

  const TaskDetailsScreen({Key? key, required this.task}) : super(key: key);

  @override
  ConsumerState<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends ConsumerState<TaskDetailsScreen> {
  late TextEditingController _titleController;
  late TextEditingController _notesController;
  late int _selectedPriority;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _notesController = TextEditingController(text: widget.task.notes ?? '');
    _selectedPriority = widget.task.priority;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveTask() {
    final updatedTask = widget.task.copyWith(
      title: _titleController.text,
      notes: _notesController.text.isEmpty ? null : _notesController.text,
      priority: _selectedPriority,
    );
    ref.read(tasksProvider.notifier).updateTask(updatedTask);
    Navigator.of(context).pop();
  }

  void _deleteTask() {
    ref.read(tasksProvider.notifier).deleteTask(widget.task.id);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_outline_rounded, color: AppColors.muted),
            onPressed: () {
              HapticFeedback.mediumImpact();
              _deleteTask();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _titleController,
                style: AppTypography.screenTitle.copyWith(
                  color: isDark ? Colors.white : AppColors.midnight,
                ),
                decoration: InputDecoration(
                  hintText: 'Task Title',
                  hintStyle: AppTypography.screenTitle.copyWith(
                    color: AppColors.muted.withOpacity(0.5),
                  ),
                  border: InputBorder.none,
                ),
                maxLines: null,
              ).animate().fadeIn().slideY(begin: 0.1),

              const SizedBox(height: 8),
              Text(
                'Created ${DateFormat('MMM d, h:mm a').format(widget.task.createdAt)}',
                style: AppTypography.small.copyWith(color: AppColors.muted),
              ).animate().fadeIn(delay: 100.ms),

              const SizedBox(height: 32),

              FloatingCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Notes',
                      style: AppTypography.smallMedium.copyWith(color: AppColors.muted),
                    ),
                    TextField(
                      controller: _notesController,
                      style: AppTypography.body.copyWith(
                        color: isDark ? Colors.white : AppColors.midnight,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Add a note...',
                        hintStyle: AppTypography.body.copyWith(
                          color: AppColors.muted.withOpacity(0.5),
                        ),
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

              const SizedBox(height: 24),

              FloatingCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Priority',
                      style: AppTypography.smallMedium.copyWith(color: AppColors.muted),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _PriorityButton(
                          label: 'None',
                          color: AppColors.muted,
                          isSelected: _selectedPriority == 0,
                          onTap: () => setState(() => _selectedPriority = 0),
                        ),
                        _PriorityButton(
                          label: 'Low',
                          color: AppColors.secondary,
                          isSelected: _selectedPriority == 1,
                          onTap: () => setState(() => _selectedPriority = 1),
                        ),
                        _PriorityButton(
                          label: 'Med',
                          color: const Color(0xFFFFB86B),
                          isSelected: _selectedPriority == 2,
                          onTap: () => setState(() => _selectedPriority = 2),
                        ),
                        _PriorityButton(
                          label: 'High',
                          color: const Color(0xFFFF6B6B),
                          isSelected: _selectedPriority == 3,
                          onTap: () => setState(() => _selectedPriority = 3),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),

              const SizedBox(height: 48),

              PrimaryButton(
                text: 'Save Changes',
                onPressed: _saveTask,
              ).animate().fadeIn(delay: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _PriorityButton extends StatelessWidget {
  final String label;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _PriorityButton({
    required this.label,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : color.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.smallMedium.copyWith(
            color: isSelected ? Colors.white : (isDark ? Colors.white : AppColors.midnight),
          ),
        ),
      ),
    );
  }
}
