import 'package:floor/floor.dart';

@entity
class Item {
  @primaryKey
  final int? id;

  final String name;
  final String qty;

  Item({this.id, required this.name, required this.qty});
}