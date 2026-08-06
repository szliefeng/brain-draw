import 'package:bestBrain/model/db/base_db_manager.dart';
import 'package:bestBrain/model/db/base_db_provider.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';

class StoryDbProvider extends BaseDbProvider {
  final String myTableName = "story_history";

  final String columnId = "id";
  final String columnTitle = "title";
  final String columnSchedule = "schedule";
  final String columnLightBulbNum = "lightBulbNum";

  int? id;

late   String title;

late   int schedule;

late   int lightBulbNum;

  StoryDbProvider();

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
    $columnTitle TEXT not null,
    $columnSchedule INTEGER not null,
    $columnLightBulbNum INTEGER not null)
    ''';
  }

  @override
  String toString() {
    return 'StoryDbProvider{id: $id, title: $title, schedule: $schedule, lightBulbNum: $lightBulbNum}';
  }

  Map<String, dynamic> toMap(String title, int schedule, int lightBulbNum) {
    Map<String, dynamic> map = {columnTitle: title, columnSchedule: schedule, columnLightBulbNum: lightBulbNum};
    if (id != null) {
      map[columnId] = id;
    }
    return map;
  }

  StoryDbProvider.fromMap(Map map) {
    id = map[columnId];
    title = map[columnTitle];
    schedule = map[columnSchedule];
    lightBulbNum = map[columnLightBulbNum];
  }

  Future<StoryDbProvider?> queryStory(String title) async {
    var db = await getDataBase();
    var map = await db.query(myTableName, where: "$columnTitle=?", whereArgs: [title]);

    if (map.isNotEmpty) {
      return StoryDbProvider.fromMap(map.first);
    }
    return null;
  }

  Future<List<StoryDbProvider>?> queryStoryList() async {
    var db = await getDataBase();
    var map = await db.query(myTableName);

    if (map.isNotEmpty) {
      return  map.map((e) => StoryDbProvider.fromMap(e)).toList();
    }
    return null;
  }

  ///添加记录,当该条记录已经有的时候变为更新。
  Future<int> addMaterial(String title, int schedule, int lightBulbNum) async {
    var db = await getDataBase();
    var provider = await queryStory(title);
    if (provider != null) {
      return await db
          .update(myTableName, provider.toMap(title, schedule, lightBulbNum), where: "$columnTitle = ?", whereArgs: [title]);
    } else {
      return await db.insert(myTableName, toMap(title, schedule, lightBulbNum));
    }
  }
}
