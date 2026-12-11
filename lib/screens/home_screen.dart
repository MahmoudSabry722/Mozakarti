import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../core/utils/text_direction_helper.dart';
import '../cubits/theme_cubit.dart';
import '../cubits/locale_cubit.dart';
import '../cubits/tasks_cubit.dart';
import '../cubits/notes_cubit.dart';
import '../localization/app_localizations.dart';
import '../localization/localization_helper.dart';
import '../models/task_model.dart';
import '../models/note_model.dart';
import 'add_edit_task.dart';
import 'add_edit_note.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    final isArabic = context.watch<LocaleCubit>().state.languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appBarTitle),
        actions: [
          Tooltip(
            message: l10n.toggleLanguageTooltip,
            child: TextButton.icon(
              onPressed: () {
                context.read<LocaleCubit>().toggleLocale();
                context.read<TasksCubit>().rescheduleNotifications();
              },
              icon: const Icon(Icons.language, size: 20),
              label: Text(
                isArabic ? 'EN' : 'ع',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.toggleThemeTooltip,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => context.read<ThemeCubit>().toggleTheme(),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          _TasksTab(),
          _NotesTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => _currentIndex == 0
                  ? const AddEditTaskScreen()
                  : const AddEditNoteScreen(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: Text(_currentIndex == 0 ? l10n.newTask : l10n.newNote),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.check_circle_outline),
            selectedIcon: const Icon(Icons.check_circle),
            label: l10n.tasksTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.note_alt_outlined),
            selectedIcon: const Icon(Icons.note_alt),
            label: l10n.notesTab,
          ),
        ],
      ),
    );
  }
}

class _TasksTab extends StatelessWidget {
  const _TasksTab();

  Color _categoryColor(String category) {
    switch (TaskCategory.normalize(category)) {
      case TaskCategory.exam:
        return Colors.redAccent;
      case TaskCategory.study:
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeCode = Localizations.localeOf(context).languageCode;
    const categories = TaskCategory.filterKeys;

    return BlocBuilder<TasksCubit, TasksState>(
      builder: (context, state) {
        final tasks = state.filteredTasks;

        return Column(
          children: [
            SizedBox(
              height: 50,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final selected = state.selectedCategory == cat;
                  return FilterChip(
                    label: Text(l10n.categoryLabel(cat)),
                    selected: selected,
                    onSelected: (_) =>
                        context.read<TasksCubit>().changeCategory(cat),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: tasks.isEmpty
                  ? Center(
                child: Text(
                  l10n.noTasksEmpty,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final TaskModel task = tasks[index];
                  final dateStr = DateFormat('MM/dd - hh:mm a', localeCode)
                      .format(task.dueDate);

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditTaskScreen(task: task),
                        ),
                      ),
                      leading: Checkbox(
                        value: task.isCompleted,
                        onChanged: (_) => context
                            .read<TasksCubit>()
                            .toggleTaskCompletion(task),
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          decoration: task.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (task.description.isNotEmpty)
                            Text(task.description,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: _categoryColor(task.category)
                                      .withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  l10n.categoryLabel(task.category),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: _categoryColor(task.category),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.access_time, size: 14),
                              const SizedBox(width: 4),
                              Text(dateStr,
                                  style: const TextStyle(fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline,
                            color: Colors.redAccent),
                        onPressed: () =>
                            context.read<TasksCubit>().deleteTask(task.id),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _NotesTab extends StatefulWidget {
  const _NotesTab();

  @override
  State<_NotesTab> createState() => _NotesTabState();
}

class _NotesTabState extends State<_NotesTab> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: context.read<NotesCubit>().state.searchQuery,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeCode = Localizations.localeOf(context).languageCode;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _searchController,
            builder: (context, value, _) {
              return TextField(
                controller: _searchController,
                textDirection: getTextDirection(value.text, context),
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                enableSuggestions: true,
                autocorrect: true,
                decoration: InputDecoration(
                  hintText: l10n.searchNotesHint,
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
                onChanged: (val) => context.read<NotesCubit>().search(val),
              );
            },
          ),
        ),
        Expanded(
          child: BlocBuilder<NotesCubit, NotesState>(
            builder: (context, state) {
              final notes = state.filteredNotes;
              if (notes.isEmpty) {
                return Center(
                  child: Text(
                    l10n.noNotesEmpty,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  final NoteModel note = notes[index];
                  final dateStr =
                  DateFormat('yyyy/MM/dd', localeCode).format(note.createdAt);

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                          color: Color(note.colorValue).withValues(alpha: 0.5),
                          width: 1.5),
                    ),
                    child: ListTile(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditNoteScreen(note: note),
                        ),
                      ),
                      title: Row(
                        children: [
                          Expanded(
                            child: Text(
                              note.title,
                              style:
                              const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Color(note.colorValue)
                                  .withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              note.subject,
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(note.colorValue),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 6),
                          Text(
                            note.content,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(dateStr,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey)),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline,
                            color: Colors.redAccent),
                        onPressed: () =>
                            context.read<NotesCubit>().deleteNote(note.id),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}