import 'package:flutter/material.dart';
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

  List<Item> items = [];
  late AppDatabase database;
  late ItemDao itemDao;

  Item? selectedItem;

  @override
  void initState() {
    super.initState();
    _initDb();
  }

  Future<void> _initDb() async {
    database = await $FloorAppDatabase.databaseBuilder('shopping.db').build();
    itemDao = database.itemDao;
    items = await itemDao.getAllItems();
    setState(() {});
  }

  void addItem() async {
    String name = itemController.text.trim();
    String qty = qtyController.text.trim();
    if (name.isEmpty || qty.isEmpty) return;

    await itemDao.insertItem(Item(name: name, qty: qty));
    items = await itemDao.getAllItems();
    setState(() {});
    itemController.clear();
    qtyController.clear();
  }

  Future<void> deleteSelectedItem() async {
    if (selectedItem == null) return;
    await itemDao.deleteItem(selectedItem!);
    items = await itemDao.getAllItems();
    selectedItem = null;
    setState(() {});
  }

  void closeDetails() {
    selectedItem = null;
    setState(() {});
  }

  Widget buildDetails(Item item) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey.shade200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Name: ${item.name}", style: const TextStyle(fontSize: 20)),
          Text("Quantity: ${item.qty}", style: const TextStyle(fontSize: 20)),
          Text("ID: ${item.id}", style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: deleteSelectedItem,
            child: const Text("Delete"),
          ),
          ElevatedButton(
            onPressed: closeDetails,
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  Widget buildList() {
    return items.isEmpty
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
          onTap: () {
            selectedItem = items[index];
            setState(() {});
          },
          child: ListTile(
            leading: Text("${index + 1}."),
            title: Text(items[index].name),
            trailing: Text("x${items[index].qty}"),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopping List"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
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
              child: isWide
                  ? Row(
                children: [
                  Expanded(child: buildList()),
                  Expanded(
                    child: selectedItem == null
                        ? Container()
                        : buildDetails(selectedItem!),
                  ),
                ],
              )
                  : selectedItem == null
                  ? buildList()
                  : buildDetails(selectedItem!),
            ),
          ],
        ),
      ),
    );
  }
}