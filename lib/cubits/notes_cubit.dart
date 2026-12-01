import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/note_model.dart';

class NotesState {
  final List<NoteModel> allNotes;
  final String searchQuery;

  NotesState({required this.allNotes, this.searchQuery = ''});

  List<NoteModel> get filteredNotes {
    final list = searchQuery.isEmpty
        ? allNotes
        : allNotes.where((n) =>
    n.title.contains(searchQuery) ||
        n.content.contains(searchQuery) ||
        n.subject.contains(searchQuery)).toList();
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }
}

class NotesCubit extends Cubit<NotesState> {
  final Box _notesBox = Hive.box('notes');

  NotesCubit() : super(NotesState(allNotes: [])) {
    loadNotes();
  }

  void loadNotes() {
    final notes = _notesBox.values
        .map((e) => NoteModel.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();
    emit(NotesState(allNotes: notes, searchQuery: state.searchQuery));
  }

  void search(String query) {
    emit(NotesState(allNotes: state.allNotes, searchQuery: query));
  }

  Future<void> addOrUpdateNote(NoteModel note) async {
    await _notesBox.put(note.id.toString(), note.toMap());
    loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await _notesBox.delete(id.toString());
    loadNotes();
  }
}