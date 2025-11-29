import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/item.dart';
import '../data/local_storage.dart';
import 'package:uuid/uuid.dart';

class ItemCubit extends Cubit<List<Item>> {
  final LocalStorage storage;
  final _uuid = Uuid();

  ItemCubit(this.storage) : super([]) {
    loadItems();
  }

  Future<void> loadItems() async {
    final items = await storage.loadItems();
    emit(items);
  }

  Future<void> addItem(String title) async {
    final newItem = Item(id: _uuid.v4(), title: title);
    final updated = [...state, newItem];
    emit(updated);
    await storage.saveItems(updated);
  }

  Future<void> toggleDone(String id) async {
    final updated = state.map((item) {
      if (item.id == id) {
        return item.copyWith(isDone: !item.isDone);
      }
      return item;
    }).toList();

    emit(updated);
    await storage.saveItems(updated);
  }

  Future<void> deleteItem(String id) async {
    final updated = state.where((e) => e.id != id).toList();
    emit(updated);
    await storage.saveItems(updated);
  }
}
