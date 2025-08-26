import 'package:flutter/material.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../presentation/viewmodels/profile_view_model.dart';
import '../widgets/chip_pill.dart';

class InterestEditPage extends StatefulWidget {
  const InterestEditPage({super.key});

  @override
  State<InterestEditPage> createState() => _InterestEditPageState();
}

class _InterestEditPageState extends State<InterestEditPage> {
  static final ProfileViewModel _vm = ProfileViewModel(); // replace with your shared VM
  final textC = TextEditingController();
  late List<String> _items;

  @override
  void initState() {
    super.initState();
    _items = List.of(_vm.interests);
  }

  @override
  void dispose() { textC.dispose(); super.dispose(); }

  void _addCurrent() {
    final v = textC.text.trim();
    if (v.isEmpty) return;
    if (!_items.contains(v)) setState(() => _items.add(v));
    textC.clear();
  }

  void _save() { _vm.setInterests(_items); Navigator.pop(context); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tell everyone about yourself'),
        actions: [TextButton(onPressed: _save, child: const Text('Save'))],
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppGradients.authBg),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('What interest you?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),

              TextField(
                controller: textC,
                decoration: const InputDecoration(hintText: 'Type an interest then press Done/Enter'),
                onSubmitted: (_) => _addCurrent(),
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 10, runSpacing: 10,
                children: _items.map((e) => ChipPill(e, onDelete: () {
                  setState(() => _items.remove(e));
                })).toList(),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addCurrent,
        label: const Text('Add'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
