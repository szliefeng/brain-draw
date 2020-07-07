import 'package:bestBrain/model/db/base_db_manager.dart';
import 'package:bestBrain/model/db/base_db_provider.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';

class MaterialDbProvider extends BaseDbProvider {
  final String myTableName = "material_table";

  final String columnId = "id";
  final String columnMaterialId = "materialId";
  final String columnIsLock = "isLock";
  final String columnDrawDataPath = "drawDataPath";
  final String columnStarNum = "starNum";

  int id;

  String materialId;

  String isLock;

  String drawDataPath;

  int starNum;

  MaterialDbProvider();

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
    $columnMaterialId TEXT not null,
    $columnStarNum INTEGER not null,
    $columnIsLock TEXT not null,
    $columnDrawDataPath TEXT not null)
    ''';
  }

  @override
  String toString() {
    return 'MaterialDbProvider{id: $id, materialId: $materialId, isLock: $isLock, drawDataPath: $drawDataPath, starNum: $starNum}';
  }

  Map<String, dynamic> toMap(String materialId, String isLock, String drawDataPath, int starNum) {
    Map<String, dynamic> map = {
      columnMaterialId: materialId,
      columnIsLock: isLock,
      columnStarNum: starNum,
      columnDrawDataPath: drawDataPath
    };
    if (id != null) {
      map[columnId] = id;
    }
    return map;
  }

  MaterialDbProvider.fromMap(Map map) {
    id = map[columnId];
    materialId = map[columnMaterialId];
    isLock = map[columnIsLock];
    starNum = map[columnStarNum];
    drawDataPath = map[columnDrawDataPath];
  }

  ///查询历史记录
  Future<List<MaterialDbProvider>> queryMaterialList() async {
    var db = await getDataBase();
    var map = await db.query(myTableName);

    if (map.isNotEmpty) {
      return map.map((e) {
        return MaterialDbProvider.fromMap(e);
      }).toList();
    }
    return null;
  }

  Future<MaterialDbProvider> queryMaterial(String materialId) async {
    var db = await getDataBase();
    var map = await db.query(myTableName, where: "$columnMaterialId=?", whereArgs: [materialId]);

    if (map.isNotEmpty) {
      return MaterialDbProvider.fromMap(map.first);
    }
    return null;
  }

  ///添加记录,当该条记录已经有的时候变为更新。
  Future<int> addMaterial(
      String materialId, String isLock, String drawDataPath, int starNum) async {
    var db = await getDataBase();
    var provider = await queryMaterial(materialId);
    if (provider != null) {
      return await db.update(myTableName, provider.toMap(materialId, isLock, drawDataPath, starNum),
          where: "$columnMaterialId = ?", whereArgs: [materialId]);
    } else {
      return await db.insert(myTableName, toMap(materialId, isLock, drawDataPath, starNum));
    }
  }
}
