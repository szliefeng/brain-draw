import 'package:bestBrain/model/db/base_db_manager.dart';
import 'package:bestBrain/model/db/base_db_provider.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';

class PetTaskDbProvider extends BaseDbProvider {
  final String myTableName = "pet_task";

  final String columnId = "id";
  final String columnTaskName = "taskName";
  final String columnFinishCount = "finishCount";
  final String columnType = "type";
  final String columnTime = "time";
  final String columnStatus = "status";
  final String columnIntervalTime = "intervalTime";

  int? id;

late   String taskName;

late   int finishCount;

late   int type;

  ///表示开始时间的时间戳
late   String time;

  ///表示间隔时间
late   String intervalTime;

  ///1表示进行中，0表示未开始
late   int status;

  PetTaskDbProvider();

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
    $columnTaskName TEXT not null,
    $columnFinishCount INTEGER not null,
    $columnTime TEXT not null,
    $columnIntervalTime TEXT not null,
    $columnStatus INTEGER not null,
    $columnType INTEGER not null)
    ''';
  }

  @override
  String toString() {
    return 'PetTaskDbProvider{id: $id, taskName: $taskName count: $finishCount type: $type status: $status time : $time intervalTime : $intervalTime';
  }

  Map<String, dynamic> toMap(String taskName, int finishCount, int type, String time, int status, String intervalTime) {
    Map<String, dynamic> map = {columnTaskName: taskName, columnFinishCount: finishCount, columnType: type, columnTime: time, columnStatus: status, columnIntervalTime: intervalTime};
    if (id != null) {
      map[columnId] = id;
    }
    return map;
  }

  PetTaskDbProvider.fromMap(Map map) {
    id = map[columnId];
    taskName = map[columnTaskName];
    finishCount = map[columnFinishCount];
    type = map[columnType];
    time = map[columnTime];
    status = map[columnStatus];
    intervalTime = map[columnIntervalTime];
  }

  Future<PetTaskDbProvider>? queryTask(String taskName) async {
    var db = await getDataBase();
    var map = await db.query(myTableName, where: "$columnTaskName=?", whereArgs: [taskName]);

    if (map.isNotEmpty) {
      return PetTaskDbProvider.fromMap(map.first);
    }
    return null;
  }

  Future<List<PetTaskDbProvider>?> queryTaskList() async {
    var db = await getDataBase();
    var map = await db.query(myTableName, orderBy: "$columnFinishCount ASC, $columnStatus DESC");

    if (map.isNotEmpty) {
      return map.map((e) => PetTaskDbProvider.fromMap(e)).toList();
    }
    return null;
  }

  Future<int> addTaskRecord(String taskName, int finishCount, int type, String time, int status, String intervalTime) async {
    var db = await getDataBase();
    var provider = await queryTask(taskName);
    if (provider != null) {
      return await db.update(myTableName, provider.toMap(taskName, provider.finishCount + finishCount, type, time, status, intervalTime),
          where: "$columnTaskName = ?", whereArgs: [taskName]);
    } else {
      return await db.insert(myTableName, toMap(taskName, finishCount, type, time, status, intervalTime));
    }
  }
}
