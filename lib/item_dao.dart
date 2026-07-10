import 'package:floor/floor.dart';
import 'item.dart';

@dao
abstract class ItemDao {
  @Query('SELECT * FROM Item')
  Future<List<Item>> getAllItems();

  @insert
  Future<void> insertItem(Item item);

  @Query('DELETE FROM Item WHERE id = :id')
  Future<void> deleteItem(int id);
}