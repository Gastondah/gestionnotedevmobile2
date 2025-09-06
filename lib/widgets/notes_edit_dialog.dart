import 'package:flutter/material.dart';

void showEditNoteDialog(
  BuildContext context,
  String currentNote,
  Function(String) onSave,
) {
  final TextEditingController controller = TextEditingController(
    text: currentNote,
  );

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Modifier la note"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "Entrez la nouvelle note",
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text("Annuler"),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          ElevatedButton(
            child: const Text("Enregistrer"),
            onPressed: () {
              if (controller.text.isNotEmpty) {
                onSave(controller.text);
              }
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
