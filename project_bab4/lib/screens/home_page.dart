import 'package:flutter/material.dart';
import '../models/note.dart';
import '../widgets/note_card.dart';

class HomePage extends StatefulWidget {
  final String? userEmail;

  const HomePage({super.key, this.userEmail});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Note> _notes = [];

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _addNote() async {
    // Navigate to form page untuk tambah catatan
    final result = await Navigator.pushNamed(
      context,
      '/form',
      arguments: {'mode': 'add'},
    );

    if (result != null && result is Note) {
      setState(() {
        _notes.add(result);
      });
      _showSnackBar('Catatan berhasil ditambahkan');
    }
  }

  void _editNote(int index) async {
    // Navigate to form page untuk edit catatan
    final result = await Navigator.pushNamed(
      context,
      '/form',
      arguments: {'mode': 'edit', 'note': _notes[index]},
    );

    if (result != null && result is Note) {
      setState(() {
        _notes[index] = result;
      });
      _showSnackBar('Catatan berhasil diperbarui');
    }
  }

  void _deleteNote(int index) {
    final note = _notes[index];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Apakah Anda yakin ingin menghapus "${note.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFB3261E),
            ),
            onPressed: () {
              setState(() {
                _notes.removeAt(index);
              });
              Navigator.pop(context);
              _showSnackBar('Catatan berhasil dihapus');
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _shareNote(int index) {
    final note = _notes[index];
    _showSnackBar('Berbagi: ${note.title}');
    // Implementasi share bisa ditambahkan dengan package share_plus
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/');
            },
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CatatanKu Pro'),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'logout') {
                _logout();
              } else if (value == 'about') {
                showAboutDialog(
                  context: context,
                  applicationName: 'CatatanKu Pro',
                  applicationVersion: '1.0.0',
                  applicationIcon: Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Color(0xFF6750A4), Color(0xFF9B8AC4)],
                      ),
                    ),
                    child: const Icon(
                      Icons.note_alt_outlined,
                      color: Colors.white,
                    ),
                  ),
                  children: [
                    const Text(
                      'Aplikasi catatan sederhana untuk kebutuhan sehari-hari.',
                    ),
                  ],
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'about',
                child: Row(
                  children: [
                    Icon(Icons.info_outline),
                    SizedBox(width: 8),
                    Text('Tentang'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8),
                    Text('Keluar'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addNote,
        backgroundColor: const Color(0xFF6750A4),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Catatan'),
      ),
      body: _notes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.note_outlined, size: 100, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada catatan',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tekan tombol + untuk menambah catatan',
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final note = _notes[index];
                return NoteCard(
                  title: note.title,
                  description: note.description,
                  createdAt: note.createdAt,
                  onEdit: () => _editNote(index),
                  onDelete: () => _deleteNote(index),
                  onShare: () => _shareNote(index),
                );
              },
            ),
    );
  }
}
