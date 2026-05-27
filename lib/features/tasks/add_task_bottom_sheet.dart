import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/models/task.dart';
import '../../core/providers/task_provider.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/primary_button.dart';
import 'package:intl/intl.dart';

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
  DateTime _dueDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  TimeOfDay? _reminderTime;

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveTask() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    DateTime? reminderDateTime;
    if (_reminderTime != null) {
      reminderDateTime = DateTime(
        _dueDate.year,
        _dueDate.month,
        _dueDate.day,
        _reminderTime!.hour,
        _reminderTime!.minute,
      );
    }

    final task = Task(
      title: title,
      notes: _notesController.text.trim(),
      priority: _selectedPriority,
      dueDate: _dueDate,
      reminderTime: reminderDateTime,
    );

    ref.read(tasksProvider.notifier).addTask(task);
    Navigator.of(context).pop();
  }

  Future<void> _selectDueDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
         return Theme(
           data: Theme.of(context).copyWith(
             colorScheme: ColorScheme.light(
               primary: AppColors.primary,
               onPrimary: Colors.white,
               surface: Theme.of(context).brightness == Brightness.dark ? AppColors.cardDark : Colors.white,
               onSurface: Theme.of(context).brightness == Brightness.dark ? Colors.white : AppColors.midnight,
             ),
             dialogBackgroundColor: Theme.of(context).brightness == Brightness.dark ? AppColors.cardDark : Colors.white,
           ),
           child: child!,
         );
       },
    );
    if (picked != null && picked != _dueDate) {
      setState(() {
        _dueDate = DateTime(picked.year, picked.month, picked.day);
      });
    }
  }

  Future<void> _selectReminderTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime ?? TimeOfDay.now(),
      builder: (context, child) {
         return Theme(
           data: Theme.of(context).copyWith(
             colorScheme: ColorScheme.light(
               primary: AppColors.primary,
               onPrimary: Colors.white,
               surface: Theme.of(context).brightness == Brightness.dark ? AppColors.cardDark : Colors.white,
               onSurface: Theme.of(context).brightness == Brightness.dark ? Colors.white : AppColors.midnight,
             ),
             dialogBackgroundColor: Theme.of(context).brightness == Brightness.dark ? AppColors.cardDark : Colors.white,
           ),
           child: child!,
         );
       },
    );
    if (picked != null) {
      setState(() {
        _reminderTime = picked;
      });
    }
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

          const SizedBox(height: 16),

          Row(
            children: [
              GestureDetector(
                onTap: _selectDueDate,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today_rounded, size: 16, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('MMM d').format(_dueDate),
                        style: AppTypography.smallMedium.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: _selectReminderTime,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: _reminderTime != null ? AppColors.secondary.withOpacity(0.1) : (isDark ? AppColors.darkBg : AppColors.border),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.access_time_rounded, size: 16, color: _reminderTime != null ? AppColors.secondary : AppColors.muted),
                      const SizedBox(width: 8),
                      Text(
                        _reminderTime != null ? _reminderTime!.format(context) : 'Time',
                        style: AppTypography.smallMedium.copyWith(
                          color: _reminderTime != null ? AppColors.secondary : AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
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
