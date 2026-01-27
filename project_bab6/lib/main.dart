import 'package:flutter/material.dart';
import 'db/database_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ← WAJIB
  runApp(const MyNoteApp());
}

class MyNoteApp extends StatelessWidget {
  const MyNoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Note App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> notes = [];

  Future<void> loadNotes() async {
    notes = await DatabaseHelper.instance.getAllNotes();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  void openForm({Map<String, dynamic>? note}) {
    final titleCtrl = TextEditingController(text: note?['title']);
    final contentCtrl = TextEditingController(text: note?['content']);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (dialogContext) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              note == null ? 'Tambah Catatan' : 'Edit Catatan',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Judul'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: contentCtrl,
              decoration: const InputDecoration(labelText: 'Isi Catatan'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () async {
                // Validasi input
                if (titleCtrl.text.trim().isEmpty ||
                    contentCtrl.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Judul dan isi catatan tidak boleh kosong!',
                      ),
                    ),
                  );
                  return;
                }

                // Simpan context sebelum async operations
                final scaffoldMessenger = ScaffoldMessenger.of(context);
                final navigator = Navigator.of(dialogContext);

                if (note == null) {
                  // INSERT - Tambah data baru
                  await DatabaseHelper.instance.insertNote({
                    'title': titleCtrl.text.trim(),
                    'content': contentCtrl.text.trim(),
                    'created_at': DateTime.now().toString(),
                  });
                  scaffoldMessenger.showSnackBar(
                    const SnackBar(
                      content: Text('Catatan berhasil ditambahkan!'),
                    ),
                  );
                } else {
                  // UPDATE - Edit data yang sudah ada
                  await DatabaseHelper.instance.updateNote(note['id'], {
                    'title': titleCtrl.text.trim(),
                    'content': contentCtrl.text.trim(),
                  });
                  scaffoldMessenger.showSnackBar(
                    const SnackBar(content: Text('Catatan berhasil diupdate!')),
                  );
                }

                // Tutup dialog
                navigator.pop();

                // Reload data dan tampilkan di console
                await loadNotes();
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void deleteNote(int id) async {
    // Tampilkan dialog konfirmasi
    final confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: const Text('Apakah Anda yakin ingin menghapus catatan ini?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    // Jika user mengonfirmasi, lakukan penghapusan
    if (confirm == true) {
      // DELETE - Hapus data
      await DatabaseHelper.instance.deleteNote(id);

      // Tampilkan pesan sukses
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Catatan berhasil dihapus!')),
        );
      }

      // Reload data
      await loadNotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Note App')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => openForm(),
        child: const Icon(Icons.add),
      ),
      body: notes.isEmpty
          ? const Center(child: Text('Belum ada catatan'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(note['title']),
                    subtitle: Text(
                      note['content'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => openForm(note: note),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteNote(note['id']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
