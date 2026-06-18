import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'api_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _showWords(BuildContext context) async {
    try {
      final words = await ApiService.getWords();

      if (!context.mounted) return;

      showModalBottomSheet(
        context: context,
        builder: (context) {
          return ListView.builder(
            itemCount: words.length,
            itemBuilder: (context, index) {
              final word = words[index];

              return ListTile(
                leading: const Icon(Icons.book),
                title: Text(word["word"]),
                subtitle: Text(word["meaning"]),
                trailing: const Icon(Icons.add),
                onTap: () async {
                  await FirebaseFirestore.instance
                      .collection("vocabulary")
                      .add({
                        "word": word["word"],
                        "meaning": word["meaning"],
                        "translation": word["translation"],
                      });

                  if (context.mounted) {
                    Navigator.pop(context);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${word["word"]} added to vocabulary!"),
                      ),
                    );
                  }
                },
              );
            },
          );
        },
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Vocabulary")),

      floatingActionButton: FloatingActionButton(
        onPressed: () => _showWords(context),
        child: const Icon(Icons.add),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection("vocabulary").snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("You haven't saved any words yet."),
            );
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(data["word"]),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Meaning: ${data["meaning"]}"),
                      Text("Translation: ${data["translation"]}"),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
