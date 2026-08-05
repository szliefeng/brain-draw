import 'package:bestBrain/model/db/base_db_manager.dart';
import 'package:bestBrain/model/db/base_db_provider.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';

class OrderListDbProvider extends BaseDbProvider {
  static final String myTableName = "order_list";

  final String columnId = "id";
  static final String columnUmentTag = "umentTag";
  static final String columnOrder = "orderIndex";
  static final String columnLevel = "level";

  int? id;

  ///关卡Tag
late   String umentTag;

  ///优先级
late   int order;

  ///关卡等级
late   int level;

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
    $columnOrder INTEGER,
    $columnLevel INTEGER)
    ''';
  }

  @override
  String toString() {
    return 'OrderListDbProvider{id: $id, tag: $umentTag orderIndex: $order level: $level}';
  }

  Map<String, dynamic> toMap(String umentTag, int order, int level) {
    Map<String, dynamic> map = {columnUmentTag: umentTag, columnOrder: order, columnLevel: level};
    if (id != null) {
      map[columnId] = id;
    }
    return map;
  }

  OrderListDbProvider.fromMap(Map map) {
    id = map[columnId];
    umentTag = map[columnUmentTag];
    order = map[columnOrder];
    level = map[columnLevel];
  }

  Future<OrderListDbProvider>? queryOrder(String umentTag) async {
    var db = await getDataBase();
    var map = await db.query(myTableName, where: "$columnUmentTag=?", whereArgs: [umentTag]);

    if (map.isNotEmpty) {
      return OrderListDbProvider.fromMap(map.first);
    }
    return null;
  }

  Future<List<OrderListDbProvider>?> queryOrderList() async {
    var db = await getDataBase();
    var map = await db.query(myTableName, orderBy: "$columnOrder DESC, $columnLevel ASC");

    if (map.isNotEmpty) {
      return map.map((e) => OrderListDbProvider.fromMap(e)).toList();
    }
    return null;
  }

  Future<int> addOrder(String umentTag, {int? level, int order = 1}) async {
    var db = await getDataBase();
    var provider = await queryOrder(umentTag);
    if (provider != null) {
      return await db.update(myTableName, provider.toMap(umentTag, provider.order + order, level: provider.level), where: "$columnUmentTag = ?", whereArgs: [umentTag]);
    } else {
      return await db.insert(myTableName, toMap(umentTag, 1, level!));
    }
  }
}
