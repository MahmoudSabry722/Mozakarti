import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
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

  final List<String> _categories = ['واجب', 'مذاكرة', 'امتحان'];
  final Map<int, String> _reminderOptions = {
    0: 'في نفس موعد المهمة',
    15: 'قبل الموعد بـ 15 دقيقة',
    60: 'قبل الموعد بساعة',
    1440: 'قبل الموعد بيوم كامل',
  };

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descController =
        TextEditingController(text: widget.task?.description ?? '');
    _selectedDateTime =
        widget.task?.dueDate ?? DateTime.now().add(const Duration(hours: 1));
    _selectedCategory = widget.task?.category ?? 'واجب';
    _remindBeforeMinutes = widget.task?.remindBeforeMinutes ?? 15;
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

    final id = widget.task?.id ??
        DateTime.now().millisecondsSinceEpoch.remainder(100000000);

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
    final formattedDate =
    DateFormat('yyyy/MM/dd - hh:mm a', 'ar').format(_selectedDateTime);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? 'إضافة مهمة جديدة' : 'تعديل المهمة'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'عنوان المهمة',
                  hintText: 'مثال: حل تمارين الرياضيات ص 45',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) =>
                val == null || val.trim().isEmpty ? 'يرجى كتابة العنوان' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'تفاصيل إضافية (اختياري)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text('التصنيف الدراسي:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                children: _categories.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return ChoiceChip(
                    label: Text(cat),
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
                title: const Text('تاريخ ووقت الاستحقاق'),
                subtitle: Text(formattedDate),
                onTap: _pickDateTime,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: _remindBeforeMinutes,
                decoration: InputDecoration(
                  labelText: 'التذكير بالإشعار',
                  prefixIcon: const Icon(Icons.notifications_active_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: _reminderOptions.entries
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
                  label: const Text('حفظ المهمة', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}