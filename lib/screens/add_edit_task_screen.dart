import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/animated_button.dart';

class AddEditTaskScreen extends StatefulWidget {
  final Task? task;

  const AddEditTaskScreen({super.key, this.task});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController titleCtrl;
  late TextEditingController descCtrl;

  bool get isEdit => widget.task != null;

  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController(text: widget.task?.title ?? '');
    descCtrl = TextEditingController(text: widget.task?.description ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Task' : 'Add Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) => v!.isEmpty ? 'กรอกชื่องาน' : null,
              ),
              TextFormField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: 'Detail'),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: AnimatedButton(
                      color: Colors.grey,
                      child: const Text(
                        'Cancel',
                        style: TextStyle(color: Colors.white),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AnimatedButton(
                      color: Colors.green,
                      child: Text(
                        isEdit ? 'Save' : 'Add',
                        style: const TextStyle(color: Colors.white),
                      ),
                      onPressed: () {
                        if (!formKey.currentState!.validate()) return;

                        Navigator.pop(
                          context,
                          isEdit
                              ? (widget.task!
                                ..title = titleCtrl.text
                                ..description = descCtrl.text)
                              : Task(
                                  id: DateTime.now().toString(),
                                  title: titleCtrl.text,
                                  description: descCtrl.text,
                                ),
                        );
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
