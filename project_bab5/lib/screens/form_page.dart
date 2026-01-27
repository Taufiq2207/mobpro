import 'package:flutter/material.dart';
import '../models/note.dart';

class FormPage extends StatefulWidget {
  final String mode;
  final Note? note;

  const FormPage({super.key, required this.mode, this.note});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.mode == 'edit' ? widget.note?.title : '',
    );
    _descriptionController = TextEditingController(
      text: widget.mode == 'edit' ? widget.note?.description : '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveNote() {
    if (_formKey.currentState!.validate()) {
      final now = DateTime.now();
      final note = Note(
        id: widget.mode == 'edit' ? widget.note!.id : now.toString(),
        title: _titleController.text,
        description: _descriptionController.text,
        createdAt: widget.mode == 'edit' ? widget.note!.createdAt : now,
        updatedAt: now,
      );

      Navigator.pop(context, note);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.mode == 'edit';

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Catatan' : 'Tambah Catatan'),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul',
                hintText: 'Masukkan judul catatan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Judul tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                hintText: 'Masukkan deskripsi catatan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
                alignLabelWithHint: true,
              ),
              maxLines: 8,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Deskripsi tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _saveNote,
              icon: const Icon(Icons.save),
              label: Text(isEdit ? 'Perbarui' : 'Simpan'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: const Color(0xFF6750A4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
