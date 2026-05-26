import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/models/task.dart';
import '../../core/providers/task_provider.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/primary_button.dart';

class AddTaskBottomSheet extends ConsumerStatefulWidget {
  const AddTaskBottomSheet({Key? key}) : super(key: key);

  @override
  ConsumerState<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends ConsumerState<AddTaskBottomSheet> {
  final _titleController = TextEditingController();
  final _notesController = TextEditingController();
  int _selectedPriority = 0;
  bool _showNotes = false;

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveTask() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final task = Task(
      title: title,
      notes: _notesController.text.trim(),
      priority: _selectedPriority,
    );

    ref.read(tasksProvider.notifier).addTask(task);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 24,
        right: 24,
        top: 32,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _titleController,
            autofocus: true,
            style: AppTypography.section.copyWith(
              color: isDark ? Colors.white : AppColors.midnight,
            ),
            decoration: InputDecoration(
              hintText: 'What needs doing?',
              hintStyle: AppTypography.section.copyWith(
                color: AppColors.muted.withOpacity(0.5),
              ),
              border: InputBorder.none,
            ),
            onSubmitted: (_) => _saveTask(),
          ),

          AnimatedSize(
            duration: 300.ms,
            curve: Curves.easeOutCubic,
            child: _showNotes
                ? Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: TextField(
                      controller: _notesController,
                      style: AppTypography.body.copyWith(
                        color: isDark ? AppColors.muted : AppColors.midnight.withOpacity(0.8),
                      ),
                      decoration: InputDecoration(
                        hintText: 'Add a note...',
                        hintStyle: AppTypography.body.copyWith(
                          color: AppColors.muted.withOpacity(0.5),
                        ),
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _saveTask(),
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              IconButton(
                onPressed: () => setState(() => _showNotes = !_showNotes),
                icon: Icon(
                  Icons.notes_rounded,
                  color: _showNotes ? AppColors.primary : AppColors.muted,
                ),
              ),
              const Spacer(),
              _PrioritySelector(
                selectedPriority: _selectedPriority,
                onSelected: (p) => setState(() => _selectedPriority = p),
              ),
            ],
          ),

          const SizedBox(height: 24),

          PrimaryButton(
            text: 'Add Task',
            onPressed: _saveTask,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _PrioritySelector extends StatelessWidget {
  final int selectedPriority;
  final Function(int) onSelected;

  const _PrioritySelector({
    required this.selectedPriority,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildDot(0, AppColors.muted, 'None'),
        const SizedBox(width: 8),
        _buildDot(1, AppColors.secondary, 'Low'),
        const SizedBox(width: 8),
        _buildDot(2, const Color(0xFFFFB86B), 'Med'),
        const SizedBox(width: 8),
        _buildDot(3, const Color(0xFFFF6B6B), 'High'),
      ],
    );
  }

  Widget _buildDot(int priority, Color color, String tooltip) {
    final isSelected = selectedPriority == priority;
    return GestureDetector(
      onTap: () => onSelected(priority),
      child: Tooltip(
        message: tooltip,
        child: AnimatedContainer(
          duration: 200.ms,
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected ? color : Colors.transparent,
            border: Border.all(
              color: isSelected ? color : color.withOpacity(0.3),
              width: 2,
            ),
          ),
          child: isSelected
              ? const Icon(Icons.check, size: 14, color: Colors.white)
                  .animate().scale(duration: 200.ms, curve: Curves.easeOutBack)
              : null,
        ),
      ),
    );
  }
}
