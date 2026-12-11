import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/utils/text_direction_helper.dart';
import '../localization/app_localizations.dart';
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
  bool _didInitSubject = false;

  final List<int> _noteColors = [
    0xFF2563EB, // Blue
    0xFF10B981, // Green
    0xFFF59E0B, // Orange
    0xFF8B5CF6, // Purple
    0xFFEC4899, // Pink
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController =
        TextEditingController(text: widget.note?.content ?? '');
    _subjectController =
        TextEditingController(text: widget.note?.subject ?? '');
    _selectedColor = widget.note?.colorValue ?? _noteColors.first;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitSubject) {
      if (widget.note == null && _subjectController.text.isEmpty) {
        _subjectController.text = AppLocalizations.of(context)!.subjectGeneral;
      }
      _didInitSubject = true;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _subjectController.dispose();
    super.dispose();
  }

  void _saveNote() {
    if (!_formKey.currentState!.validate()) return;

    final id = widget.note?.id ??
        DateTime.now().millisecondsSinceEpoch.remainder(100000000);
    final defaultSubject = AppLocalizations.of(context)!.subjectGeneral;

    final newNote = NoteModel(
      id: id,
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      subject: _subjectController.text.trim().isEmpty
          ? defaultSubject
          : _subjectController.text.trim(),
      createdAt: widget.note?.createdAt ?? DateTime.now(),
      colorValue: _selectedColor,
    );

    context.read<NotesCubit>().addOrUpdateNote(newNote);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final quickSubjects = [
      l10n.subjectArabic,
      l10n.subjectMath,
      l10n.subjectScience,
      l10n.subjectEnglish,
      l10n.subjectSocialStudies,
      l10n.subjectGeneral,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? l10n.newNote : l10n.editNoteTitle),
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
                      labelText: l10n.noteTitleLabel,
                      hintText: l10n.noteTitleHint,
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
                valueListenable: _subjectController,
                builder: (context, value, _) {
                  return TextFormField(
                    controller: _subjectController,
                    textDirection: getTextDirection(value.text, context),
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    enableSuggestions: true,
                    autocorrect: true,
                    decoration: InputDecoration(
                      labelText: l10n.subjectLabel,
                      prefixIcon: const Icon(Icons.menu_book),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: quickSubjects.map((sub) {
                  return ActionChip(
                    label: Text(sub, style: const TextStyle(fontSize: 12)),
                    onPressed: () => setState(() => _subjectController.text = sub),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _contentController,
                builder: (context, value, _) {
                  return TextFormField(
                    controller: _contentController,
                    maxLines: 6,
                    textDirection: getTextDirection(value.text, context),
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    enableSuggestions: true,
                    autocorrect: true,
                    decoration: InputDecoration(
                      labelText: l10n.noteContentLabel,
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (val) => val == null || val.trim().isEmpty
                        ? l10n.contentRequiredError
                        : null,
                  );
                },
              ),
              const SizedBox(height: 20),
              Text(l10n.highlightColorLabel,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: _noteColors.map((color) {
                  return GestureDetector(
                    onTap: () => setState(() => _selectedColor = color),
                    child: Container(
                      margin: const EdgeInsetsDirectional.only(end: 12),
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
                  label: Text(l10n.saveNoteButton,
                      style: const TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}