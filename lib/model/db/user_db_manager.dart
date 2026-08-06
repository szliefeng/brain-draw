import 'dart:async';
import 'package:bestBrain/model/db/base_db_manager.dart';
import 'package:bestBrain/model/db/provider/order_list_db_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class UserDbManager extends BaseDbManager {
  static const _VERSION = 2;

  static const _NAME = "user.db";

  static Database? _database;

  ///初始化
  @override
  Future init() async {
    // open the database
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, _NAME);
    _database =
        await openDatabase(path, version: _VERSION, onCreate: (Database db, int version) async {
      debugPrint("创建dataBase成功");
      // When creating the db, create the table
      //await db.execute("CREATE TABLE Test (id INTEGER PRIMARY KEY, name TEXT, value INTEGER, num REAL)");
    }, onUpgrade: (Database db, int oldVersion, int newVersion) async {
          var batch = db.batch();
          if (oldVersion == 1) {
            _updateTableCompanyV1toV2(batch);
          }
          await batch.commit(continueOnError : true);
        });
  }

  ///更新数据库Version: 1->2.
  void _updateTableCompanyV1toV2(Batch batch) {
    batch.execute('ALTER TABLE ${OrderListDbProvider.myTableName} ADD ${OrderListDbProvider.columnLevel} INTEGER');
  }

   ///表是否存在
  @override
  isTableExits(String tableName) async {
    await getCurrentDatabase();
    var res = await _database
        !.rawQuery!("select * from Sqlite_master where type = 'table' and name = '$tableName'");
    return res != null && res.length > 0;
  }

  ///获取当前数据库对象
  @override
  Future<Database> getCurrentDatabase() async {
    if (_database == null) {
      await init();
    }
    return _database!;
  }

  ///关闭
  @override
  Future close() async {
    _database?.close();
    _database = null;
  }
}
