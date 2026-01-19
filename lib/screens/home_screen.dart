import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_edit_task_screen.dart';
import 'task_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> tasks = [];
  String keyword = '';

  void _sortTasks() {
    tasks.sort((a, b) {
      if (a.isPinned == b.isPinned) return 0;
      return a.isPinned ? -1 : 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    final filtered = tasks
        .where(
          (t) => t.title.toLowerCase().contains(keyword.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('To day - To do'),
        actions: [
          IconButton(
            icon: Icon(
              widget.isDark ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: widget.onToggleTheme,
          )
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor:
            widget.isDark ? Colors.red : Colors.orange,
        child: const Icon(Icons.add),
        onPressed: () async {
          final t = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditTaskScreen(),
            ),
          );
          if (t != null) {
            setState(() {
              tasks.add(t);
              _sortTasks();
            });
          }
        },
      ),

      body: Column(
        children: [
          // 🔍 SEARCH
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              style: TextStyle(color: textColor),
              decoration: InputDecoration(
                hintText: 'Search task ...',
                hintStyle: TextStyle(
                  color: textColor.withOpacity(0.5),
                ),
                prefixIcon: Icon(Icons.search, color: textColor),
              ),
              onChanged: (v) => setState(() => keyword = v),
            ),
          ),

          Expanded(
            child: ReorderableListView(
              onReorder: (oldIndex, newIndex) {
                if (newIndex > oldIndex) newIndex--;

                setState(() {
                  final item = filtered.removeAt(oldIndex);
                  filtered.insert(newIndex, item);

                  tasks
                    ..clear()
                    ..addAll(filtered);

                  _sortTasks();
                });
              },
              children: [
                for (final task in filtered)
                  Dismissible(
                    key: ValueKey(task.id),

                    background: Container(
                      color: Colors.orange,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 20),
                      child:
                          const Icon(Icons.star, color: Colors.white),
                    ),
                    
                    secondaryBackground: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      child: const Icon(Icons.delete,
                          color: Colors.white),
                    ),

                    confirmDismiss: (d) async {
                      if (d == DismissDirection.startToEnd) {
                        setState(() {
                          task.isPinned = !task.isPinned;
                          _sortTasks();
                        });
                        return false;
                      }
                      return true;
                    },

                    onDismissed: (_) =>
                        setState(() => tasks.remove(task)),

                    child: ListTile(
                      leading: Checkbox(
                        value: task.isCompleted,
                        activeColor:
                            Theme.of(context).colorScheme.primary,
                        checkColor:
                            Theme.of(context).colorScheme.onPrimary,
                        onChanged: (v) =>
                            setState(() => task.isCompleted = v!),
                      ),

                      title: Row(
                        children: [
                          if (task.isPinned)
                            Icon(
                              Icons.star,
                              color: widget.isDark
                                  ? Colors.red
                                  : Colors.orange,
                            ),
                          const SizedBox(width: 6),
                          Text(
                            task.title,
                            style: TextStyle(color: textColor),
                          ),
                        ],
                      ),

                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              TaskDetailScreen(task: task),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
