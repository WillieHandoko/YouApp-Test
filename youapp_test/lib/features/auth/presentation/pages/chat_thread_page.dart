import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youapp_test/features/auth/presentation/controllers/chat_controller.dart';
import '../../../../data/repositories/chat_repository.dart';

class ChatThreadPage extends StatelessWidget {
  const ChatThreadPage({super.key, required this.peerUserId});
  final String peerUserId;

  @override
  Widget build(BuildContext context) {
    // create a ChatController scoped to this page
    final ctrl = Get.put(ChatController(Get.find<ChatRepository>(), peerUserId: peerUserId));

    final inputC = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Chat')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.separated(
              reverse: false,
              padding: const EdgeInsets.all(12),
              itemCount: ctrl.messages.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final m = ctrl.messages[i];
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(m.content),
                  ),
                );
              },
            )),
          ),
          SafeArea(
            top: false,
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: inputC,
                      decoration: const InputDecoration(hintText: 'Message...'),
                      onSubmitted: (_) async {
                        await ctrl.send(inputC.text);
                        inputC.clear();
                      },
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () async {
                    await ctrl.send(inputC.text);
                    inputC.clear();
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}