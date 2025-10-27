import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/text_list_provider.dart';

class TextList extends ConsumerWidget {
  TextList({super.key});
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textList = ref.watch(textListProvider); // watch the list

    return Scaffold(
      appBar: AppBar(title: Text("Riverpod Text List")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: "Enter text",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                ref.read(textListProvider.notifier).addItem(controller.text);
                controller.clear(); // clear after adding
              },
              child: Text("Add to List"),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: textList.length,
                itemBuilder: (context, index) {
                  return ListTile(title: Text(textList[index]));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
