import 'package:get/get.dart';
import '../../../../data/models/message.dart';
import '../../../../data/repositories/chat_repository.dart';

class ChatController extends GetxController {
  ChatController(this._repo, {required this.peerUserId});
  final ChatRepository _repo;
  final String peerUserId;

  final messages = <MessageModel>[].obs;
  String? _cursor;
  var loading = false.obs;

  Future<void> loadMore() async {
    if (loading.value) return;
    loading(true);
    try {
      final batch = await _repo.viewMessages(withUserId: peerUserId, cursor: _cursor);
      messages.addAll(batch);
      _cursor = batch.length == 50 ? batch.last.id : null;
    } finally { loading(false); }
  }

  Future<void> send(String text) async {
    if (text.trim().isEmpty) return;
    await _repo.sendMessage(toUserId: peerUserId, content: text.trim());
    // optimistic refresh
    messages.clear();
    _cursor = null;
    await loadMore();
  }

  @override
  void onInit() {
    super.onInit();
    loadMore();
  }
}