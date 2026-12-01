import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/note_model.dart';
import '../cubits/notes_cubit.dart';

class AddEditNoteScreen extends StatefulWidget {
  final NoteModel? note;
  const AddEditNoteScreen({super.key, this.note});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late TextEditingController _subjectController;
  late int _selectedColor;

  final List<String> _quickSubjects = [
    'اللغة العربية',
    'الرياضيات',
    'العلوم',
    'اللغة الإنجليزية',
    'الدراسات',
    'عام'
  ];

  final List<int> _noteColors = [
    0xFF2563EB, // أزرق
    0xFF10B981, // أخضر
    0xFFF59E0B, // برتقالي
    0xFF8B5CF6, // بنفسجي
    0xFFEC4899, // وردي
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController =
        TextEditingController(text: widget.note?.content ?? '');
    _subjectController =
        TextEditingController(text: widget.note?.subject ?? 'عام');
    _selectedColor = widget.note?.colorValue ?? _noteColors.first;
  }

  void _saveNote() {
    if (!_formKey.currentState!.validate()) return;

    final id = widget.note?.id ??
        DateTime.now().millisecondsSinceEpoch.remainder(100000000);

    final newNote = NoteModel(
      id: id,
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      subject: _subjectController.text.trim().isEmpty
          ? 'عام'
          : _subjectController.text.trim(),
      createdAt: widget.note?.createdAt ?? DateTime.now(),
      colorValue: _selectedColor,
    );

    context.read<NotesCubit>().addOrUpdateNote(newNote);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'ملاحظة جديدة' : 'تعديل الملاحظة'),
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
                  labelText: 'عنوان الملاحظة',
                  hintText: 'مثال: ملخص قوانين الحركة',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) =>
                val == null || val.trim().isEmpty ? 'يرجى كتابة العنوان' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _subjectController,
                decoration: InputDecoration(
                  labelText: 'المادة الدراسية',
                  prefixIcon: const Icon(Icons.menu_book),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _quickSubjects.map((sub) {
                  return ActionChip(
                    label: Text(sub, style: const TextStyle(fontSize: 12)),
                    onPressed: () => setState(() => _subjectController.text = sub),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contentController,
                maxLines: 6,
                decoration: InputDecoration(
                  labelText: 'محتوى الملاحظة',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) =>
                val == null || val.trim().isEmpty ? 'يرجى كتابة المحتوى' : null,
              ),
              const SizedBox(height: 20),
              const Text('لون التمييز:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: _noteColors.map((color) {
                  return GestureDetector(
                    onTap: () => setState(() => _selectedColor = color),
                    child: Container(
                      margin: const EdgeInsets.only(left: 12),
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Color(color),
                        shape: BoxShape.circle,
                        border: _selectedColor == color
                            ? Border.all(width: 3, color: Colors.black54)
                            : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _saveNote,
                  icon: const Icon(Icons.save),
                  label: const Text('حفظ الملاحظة', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}