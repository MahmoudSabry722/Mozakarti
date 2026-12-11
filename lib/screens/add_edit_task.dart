import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../core/database/hive_service.dart';
import '../core/utils/text_direction_helper.dart';
import '../localization/app_localizations.dart';
import '../localization/localization_helper.dart';
import '../models/task_model.dart';
import '../cubits/tasks_cubit.dart';

class AddEditTaskScreen extends StatefulWidget {
  final TaskModel? task;
  const AddEditTaskScreen({super.key, this.task});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late DateTime _selectedDateTime;
  late String _selectedCategory;
  late int _remindBeforeMinutes;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descController =
        TextEditingController(text: widget.task?.description ?? '');
    _selectedDateTime =
        widget.task?.dueDate ?? DateTime.now().add(const Duration(hours: 1));
    _selectedCategory = TaskCategory.normalize(
      widget.task?.category ?? TaskCategory.homework,
    );
    _remindBeforeMinutes = widget.task?.remindBeforeMinutes ?? 15;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
    );
    if (time == null) return;

    setState(() {
      _selectedDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  void _saveTask() {
    if (!_formKey.currentState!.validate()) return;

    final id = widget.task?.id ?? HiveService.generateSafeId();

    final newTask = TaskModel(
      id: id,
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      dueDate: _selectedDateTime,
      category: _selectedCategory,
      remindBeforeMinutes: _remindBeforeMinutes,
      isCompleted: widget.task?.isCompleted ?? false,
    );

    context.read<TasksCubit>().addOrUpdateTask(newTask);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeCode = Localizations.localeOf(context).languageCode;
    final formattedDate =
        DateFormat('yyyy/MM/dd - hh:mm a', localeCode).format(_selectedDateTime);
    final reminderOptions = <int, String>{
      0: l10n.reminderAtTime,
      15: l10n.reminder15Min,
      60: l10n.reminder1Hour,
      1440: l10n.reminder1Day,
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? l10n.addTaskTitle : l10n.editTaskTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _titleController,
                builder: (context, value, _) {
                  return TextFormField(
                    controller: _titleController,
                    textDirection: getTextDirection(value.text, context),
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    enableSuggestions: true,
                    autocorrect: true,
                    decoration: InputDecoration(
                      labelText: l10n.taskTitleLabel,
                      hintText: l10n.taskTitleHint,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (val) => val == null || val.trim().isEmpty
                        ? l10n.titleRequiredError
                        : null,
                  );
                },
              ),
              const SizedBox(height: 16),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _descController,
                builder: (context, value, _) {
                  return TextFormField(
                    controller: _descController,
                    maxLines: 3,
                    textDirection: getTextDirection(value.text, context),
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    enableSuggestions: true,
                    autocorrect: true,
                    decoration: InputDecoration(
                      labelText: l10n.taskDescriptionLabel,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              Text(l10n.studyCategoryLabel,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                children: TaskCategory.taskKeys.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return ChoiceChip(
                    label: Text(l10n.categoryLabel(cat)),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.grey.shade400),
                ),
                leading: const Icon(Icons.calendar_month),
                title: Text(l10n.dueDateTimeLabel),
                subtitle: Text(formattedDate),
                onTap: _pickDateTime,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                initialValue: _remindBeforeMinutes,
                decoration: InputDecoration(
                  labelText: l10n.notificationReminderLabel,
                  prefixIcon: const Icon(Icons.notifications_active_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: reminderOptions.entries
                    .map((e) =>
                    DropdownMenuItem(value: e.key, child: Text(e.value)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _remindBeforeMinutes = val);
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _saveTask,
                  icon: const Icon(Icons.check),
                  label:
                  Text(l10n.saveTaskButton, style: const TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}