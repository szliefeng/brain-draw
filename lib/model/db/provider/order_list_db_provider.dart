import 'package:bestBrain/model/db/base_db_manager.dart';
import 'package:bestBrain/model/db/base_db_provider.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';

class OrderListDbProvider extends BaseDbProvider {
  final String myTableName = "order_list";

  final String columnId = "id";
  final String columnUmentTag = "umentTag";
  final String columnOrder = "orderIndex";

  int id;

  ///关卡Tag
  String umentTag;

  ///优先级
  int order;

  OrderListDbProvider();

  @override
  BaseDbManager getDbManager() {
    return UserDbManager();
  }

  @override
  tableName() {
    return myTableName;
  }

  @override
  tableSqlString() {
    return tableBaseString(myTableName, columnId) +
        '''
    $columnUmentTag TEXT not null,
    $columnOrder INTEGER)
    ''';
  }

  @override
  String toString() {
    return 'OrderListDbProvider{id: $id, tag: $umentTag orderIndex: $order}';
  }

  Map<String, dynamic> toMap(String umentTag, int order) {
    Map<String, dynamic> map = {columnUmentTag: umentTag, columnOrder: order};
    if (id != null) {
      map[columnId] = id;
    }
    return map;
  }

  OrderListDbProvider.fromMap(Map map) {
    id = map[columnId];
    umentTag = map[columnUmentTag];
    order = map[columnOrder];
  }

  Future<OrderListDbProvider> queryOrder(String umentTag) async {
    var db = await getDataBase();
    var map = await db.query(myTableName, where: "$columnUmentTag=?", whereArgs: [umentTag]);

    if (map.isNotEmpty) {
      return OrderListDbProvider.fromMap(map.first);
    }
    return null;
  }

  Future<List<OrderListDbProvider>> queryOrderList() async {
    var db = await getDataBase();
    var map = await db.query(myTableName);

    if (map.isNotEmpty) {
      return map.map((e) => OrderListDbProvider.fromMap(e)).toList();
    }
    return null;
  }

  Future<int> addOrder(String umentTag, {int order = 1}) async {
    var db = await getDataBase();
    var provider = await queryOrder(umentTag);
    if (provider != null) {
      return await db.update(myTableName, provider.toMap(umentTag, provider.order + order), where: "$columnUmentTag = ?", whereArgs: [umentTag]);
    } else {
      return await db.insert(myTableName, toMap(umentTag, order));
    }
  }
}
