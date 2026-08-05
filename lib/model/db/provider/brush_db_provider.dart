import 'package:bestBrain/model/db/base_db_manager.dart';
import 'package:bestBrain/model/db/base_db_provider.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';

class BrushDbProvider extends BaseDbProvider {
  final String myTableName = "brush_list";

  final String columnId = "id";
  final String columnBrushName = "brushName";
  final String columnVideoCount = "videoCount";

  int? id;

  ///笔刷名字
late   String brushName;

  ///激励视频观看次数
late   int videoCount;

  BrushDbProvider();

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
    $columnBrushName TEXT not null,
    $columnVideoCount INTEGER)
    ''';
  }

  @override
  String toString() {
    return 'BrushDbProvider{id: $id, brushName: $brushName}';
  }

  Map<String, dynamic> toMap(String brushName, int videoCount) {
    Map<String, dynamic> map = {columnBrushName: brushName, columnVideoCount: videoCount};
    if (id != null) {
      map[columnId] = id;
    }
    return map;
  }

  BrushDbProvider.fromMap(Map map) {
    id = map[columnId];
    brushName = map[columnBrushName];
    videoCount = map[columnVideoCount];
  }

  Future<BrushDbProvider?> queryBrush(String brushName) async {
    var db = await getDataBase();
    var map = await db.query(myTableName, where: "$columnBrushName=?", whereArgs: [brushName]);

    if (map.isNotEmpty) {
      return BrushDbProvider.fromMap(map.first);
    }
    return null;
  }

  Future<List<BrushDbProvider>?> queryBrushList() async {
    var db = await getDataBase();
    var map = await db.query(myTableName);

    if (map.isNotEmpty) {
      return map.map((e) => BrushDbProvider.fromMap(e)).toList();
    }
    return null;
  }

  ///添加记录,当该条记录已经有的时候变为更新。
  Future<int> addBrush(String brushName, int videoCount) async {
    var db = await getDataBase();
    var provider = await queryBrush(brushName);
    if (provider != null) {
      return await db.update(myTableName, provider.toMap(brushName, videoCount),
          where: "$columnBrushName = ?", whereArgs: [brushName]);
    } else {
      return await db.insert(myTableName, toMap(brushName, videoCount));
    }
  }
}
