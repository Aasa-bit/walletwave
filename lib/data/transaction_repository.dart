import 'package:hive_flutter/hive_flutter.dart';
import 'package:walletwave/models/transaction.dart';

class TransactionRepository {
  static const String boxName = 'transactions_box';

  Future<Box> _openBox() async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box(boxName);
    }
    return Hive.openBox(boxName);
  }

  Future<List<Transaction>> getAll() async {
    final box = await _openBox();
    final items = box.values.map((raw) => Transaction.fromMap(raw)).toList();

    items.sort((a, b) => b.date.compareTo(a.date));
    return items;
  }

  Future<void> add(Transaction transaction) async {
    final box = await _openBox();
    await box.put(transaction.id, transaction.toMap());
  }

  Future<void> update(Transaction transaction) async {
    final box = await _openBox();
    await box.put(transaction.id, transaction.toMap());
  }

  Future<void> delete(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }

  Future<void> clearAll() async {
    final box = await _openBox();
    await box.clear();
  }
}
