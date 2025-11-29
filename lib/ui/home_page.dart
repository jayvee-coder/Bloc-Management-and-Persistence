import 'package:blocmanagement/model/item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/item_cubit.dart';
import 'add_item_dialog.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My To-Dos")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AddItemDialog(),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<ItemCubit, List<Item>>(
        builder: (context, items) {
          if (items.isEmpty) {
            return const Center(child: Text("No tasks yet."));
          }

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              return ListTile(
                title: Text(
                  item.title,
                  style: TextStyle(
                    decoration: item.isDone
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                leading: Checkbox(
                  value: item.isDone,
                  onChanged: (_) {
                    context.read<ItemCubit>().toggleDone(item.id);
                  },
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    context.read<ItemCubit>().deleteItem(item.id);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
