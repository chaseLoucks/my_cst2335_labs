import 'package:flutter/material.dart';

// NEW IMPORTS
import 'item.dart';
import 'item_dao.dart';
import 'app_database.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final TextEditingController itemController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();

  List<Map<String, dynamic>> items = [];

  // NEW DB FIELDS
  late AppDatabase database;
  late ItemDao itemDao;

  @override
  void initState() {
    super.initState();
    _initDb();
  }

  Future<void> _initDb() async {
    database = await $FloorAppDatabase.databaseBuilder('shopping.db').build();
    itemDao = database.itemDao;

    List<Item> dbItems = await itemDao.getAllItems();

    setState(() {
      items = dbItems
          .map((i) => {"id": i.id, "name": i.name, "qty": i.qty})
          .toList();
    });
  }

  void addItem() async {
    String name = itemController.text.trim();
    String qty = qtyController.text.trim();

    if (name.isEmpty || qty.isEmpty) return;

    // INSERT INTO DB
    await itemDao.insertItem(Item(name: name, qty: qty));

    // RELOAD DB
    List<Item> dbItems = await itemDao.getAllItems();

    setState(() {
      items = dbItems
          .map((i) => {"id": i.id, "name": i.name, "qty": i.qty})
          .toList();
    });

    itemController.clear();
    qtyController.clear();
  }

  void deleteItem(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Item"),
        content: const Text("Do you want to delete this item?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () async {
              int id = items[index]["id"];

              // DELETE FROM DB
              await itemDao.deleteItem(id);

              // RELOAD DB
              List<Item> dbItems = await itemDao.getAllItems();

              setState(() {
                items = dbItems
                    .map((i) => {"id": i.id, "name": i.name, "qty": i.qty})
                    .toList();
              });

              Navigator.pop(context);
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopping List"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextField(
                    controller: itemController,
                    decoration: const InputDecoration(
                      labelText: "Item",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 80,
                  child: TextField(
                    controller: qtyController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Qty",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: addItem,
                  child: const Text("Add"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: items.isEmpty
                  ? const Center(
                child: Text(
                  "There are no items in the list",
                  style: TextStyle(fontSize: 18),
                ),
              )
                  : ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onLongPress: () => deleteItem(index),
                    child: ListTile(
                      leading: Text("${index + 1}."),
                      title: Text(items[index]["name"]),
                      trailing: Text("x${items[index]["qty"]}"),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}