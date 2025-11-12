import 'package:firebase_core/firebase_core.dart'; // <-- add this
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:firebase_database/firebase_database.dart';

// ------------------- DiaryViewPage -------------------
class DiaryViewPage extends StatelessWidget {
  final String diaryEntry;

  const DiaryViewPage({super.key, required this.diaryEntry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD3E7DF),
      appBar: AppBar(
        title: const Text("My Diary Entry"),
        backgroundColor: const Color(0xFF3B6B4B),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Text(
            diaryEntry,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------- DiaryPage -------------------
class DiaryPage extends StatefulWidget {
  const DiaryPage({super.key});

  @override
  State<DiaryPage> createState() => _DiaryPageState();
}

class _DiaryPageState extends State<DiaryPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _entryController = TextEditingController();

  // 🔹 Firebase Realtime Database reference with URL
  final DatabaseReference _dbRef = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: 'https://jhun-16535-default-rtdb.firebaseio.com/',
  ).ref('entries');

  List<Map<String, dynamic>> _entries = [];

  @override
  void initState() {
    super.initState();
    _listenToEntries();
  }

  // 🔹 Listen to real-time updates
  void _listenToEntries() {
    _dbRef.onValue.listen((DatabaseEvent event) {
      final data = event.snapshot.value;
      if (data != null && data is Map) {
        final loadedEntries = data.entries.map((e) {
          final value = Map<String, dynamic>.from(e.value);
          return {
            'id': e.key,
            'title': value['title'] ?? '',
            'text': value['text'] ?? '',
            'datetime': value['datetime'] ?? '',
          };
        }).toList();

        setState(() {
          _entries = loadedEntries.reversed.toList(); // latest first
        });
      } else {
        setState(() {
          _entries = [];
        });
      }
    });
  }

  // 🔹 Save entry to Firebase
  void _saveEntry() async {
    final title = _titleController.text.trim();
    final text = _entryController.text.trim();
    final dateTime = DateFormat('yyyy-MM-dd – hh:mm a').format(DateTime.now());

    if (title.isNotEmpty || text.isNotEmpty) {
      await _dbRef.push().set({
        'title': title,
        'text': text,
        'datetime': dateTime,
      });

      _titleController.clear();
      _entryController.clear();
    }
  }

  // 🔹 Delete entry from Firebase
  void _deleteEntry(String id) async {
    await _dbRef.child(id).remove();
  }

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFFD3E7DF);
    const buttonColor = Color(0xFF3B6B4B);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text("My Diary"),
        backgroundColor: buttonColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "What made you smile today?",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
            ),
            const SizedBox(height: 16),

            // Title input
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: "Title",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              style: const TextStyle(fontFamily: 'Poppins'),
            ),

            const SizedBox(height: 12),

            // Text input
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: _entryController,
                maxLines: null,
                expands: true,
                style: const TextStyle(
                  fontSize: 16,
                  fontFamily: 'Poppins',
                ),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Write your diary entry...",
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _saveEntry,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Save",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Poppins',
                      color: Colors.white,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    _titleController.clear();
                    _entryController.clear();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Clear",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Poppins',
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 10),
            const Text(
              "Saved Entries",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
            ),
            const SizedBox(height: 10),

            // List of entries (Realtime)
            Expanded(
              child: _entries.isEmpty
                  ? const Center(
                      child: Text(
                        "No entries yet.",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _entries.length,
                      itemBuilder: (context, index) {
                        final entry = _entries[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(
                              entry['title'] ?? '',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                fontFamily: 'Poppins',
                              ),
                            ),
                            subtitle: Text(
                              entry['datetime'] ?? '',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                fontFamily: 'Poppins',
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.redAccent),
                              onPressed: () => _deleteEntry(entry['id']),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DiaryViewPage(
                                    diaryEntry:
                                        "${entry['title']}\n\n${entry['text']}\n\n${entry['datetime']}",
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
