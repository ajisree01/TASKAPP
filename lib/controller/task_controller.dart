import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:productsapp/model/item_model.dart';
import 'package:sembast/sembast.dart';
import 'package:sembast/sembast_io.dart';

class ItemProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late Database _db;
  final StoreRef<String, Map<String, dynamic>> _store = StoreRef.main();
  List<Item> _items = [];
  bool _isLoading = false;
  String? _error;

  List<Item> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ItemProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    await _initDatabase();
    await fetchItems();
  }

  Future<void> _initDatabase() async {
    final appDir = await getApplicationDocumentsDirectory();
    _db = await databaseFactoryIo.openDatabase('${appDir.path}/app.db');
  }

  Future<void> fetchItems() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final snapshot = await _firestore.collection('items').get();
      _items = snapshot.docs.map((doc) => Item.fromFirestore(doc)).toList();

      // Cache to local storage
      await _store.drop(_db); // Clear old data
      await _store.addAll(
        _db,
        _items.map((item) => item.toFirestore()).toList(),
      );
    } catch (e) {
      _error = 'Failed to fetch items: $e';
      // Load from cache if online fetch fails
      final finder = Finder(sortOrders: [SortOrder('createdDate')]);
      final cachedRecords = await _store.find(_db, finder: finder);
      _items =
          cachedRecords
              .map(
                (record) => Item.fromMap(
                  record.value as Map<String, dynamic>,
                  id: record.key,
                ),
              )
              .toList();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addItem(Item item) async {
    try {
      final docRef = await _firestore
          .collection('items')
          .add(item.toFirestore());
      final newItem = Item(
        id: docRef.id,
        title: item.title,
        description: item.description,
        status: item.status,
        createdDate: item.createdDate,
      );
      _items.add(newItem);
      await _store.record(docRef.id).put(_db, newItem.toFirestore());
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add item: $e';
      notifyListeners();
    }
  }

  void updateItem(
    String id,
    String newTitle,
    String newDescription,
    String newStatus,
  ) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index] = Item(
        id: _items[index].id,
        title: newTitle,
        description: newDescription,
        status: newStatus,
        createdDate: _items[index].createdDate,
      );
      notifyListeners();
    }
  }

  deleteItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}
