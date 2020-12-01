import 'package:bestBrain/model/db/base_db_manager.dart';
import 'package:bestBrain/model/db/base_db_provider.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';
import 'package:flutter/cupertino.dart';

class PetRewardedDbProvider extends BaseDbProvider {
  final String myTableName = "pet_rewarded";

  final String columnId = "id";
  final String columnPetName = "petName";
  final String columnPetStatus = "petStatus";

  int id;

  String petName;

  ///表示当前关卡的状态 1表示已解锁 0表示已看广告 -1表示未看广告
  int petStatus;

  PetRewardedDbProvider();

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
    $columnPetName TEXT not null,
    $columnPetStatus INTEGER)
    ''';
  }

  @override
  String toString() {
    return 'PetRewardedDbProvider{id: $id, petName: $petName petStatus: $petStatus}';
  }

  Map<String, dynamic> toMap(String petName, int petStatus) {
    Map<String, dynamic> map = {columnPetName: petName, columnPetStatus: petStatus};
    if (id != null) {
      map[columnId] = id;
    }
    return map;
  }

  PetRewardedDbProvider.fromMap(Map map) {
    id = map[columnId];
    petName = map[columnPetName];
    petStatus = map[columnPetStatus];
  }

  Future<PetRewardedDbProvider> queryPetLevel(String petName) async {
    var db = await getDataBase();
    var map = await db.query(myTableName, where: "$columnPetName=?", whereArgs: [petName]);

    if (map.isNotEmpty) {
      return PetRewardedDbProvider.fromMap(map.first);
    }
    return null;
  }

  Future<List<PetRewardedDbProvider>> queryPetLevelList() async {
    var db = await getDataBase();
    var map = await db.query(myTableName);

    if (map.isNotEmpty) {
      return map.map((e) => PetRewardedDbProvider.fromMap(e)).toList();
    }
    return null;
  }

  Future<int> addPetLevel(String petName, int petStatus) async {
    var db = await getDataBase();
    var provider = await queryPetLevel(petName);
    debugPrint("provider --> ${provider.toString()}");

    if (provider != null) {
      return await db.update(myTableName, provider.toMap(petName, petStatus),
          where: "$columnPetName = ?", whereArgs: [petName]);
    } else {
      debugPrint("insert");
      return await db.insert(myTableName, toMap(petName, petStatus));
    }
  }
}
