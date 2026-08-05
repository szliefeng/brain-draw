import 'package:bestBrain/model/db/base_db_manager.dart';
import 'package:bestBrain/model/db/base_db_provider.dart';
import 'package:bestBrain/model/db/data_db_manager.dart';

class TranslateDbProvider extends BaseDbProvider {
  final String myTableName = "TRANSLATION";

  final String columnId = "_id";
  final String columnKey = "key";
  final String columnDE = "DE";
  final String columnEN = "EN";
  final String columnES = "ES";
  final String columnFR = "FR";
  final String columnIT = "IT";
  final String columnJA = "JA";
  final String columnKO = "KO";
  final String columnPT = "PT";
  final String columnRU = "RU";
  final String columnTR = "TR";
  final String columnZH = "ZH";
  final String columnZHCN = "ZH__CN";
  final String columnVI = "VI";
  final String columnHI = "HI";
  final String columnTH = "TH";

late   int id;
late   String key;
late   String de;
late   String en;
late   String es;
late   String fr;
late   String it;
late   String ja;
late   String ko;
late   String pt;
late   String ru;
late   String tr;
late   String zh;
late   String zhcn;
late   String vi;
late   String hi;
late   String th;

  TranslateDbProvider();

  @override
  BaseDbManager getDbManager() {
    return DataDbManager();
  }

  @override
  tableName() {
    return myTableName;
  }

  @override
  tableSqlString() {
    return tableBaseString(myTableName, columnId) +
        '''
    $columnKey TEXT not null,
    $columnDE TEXT not null,
    $columnEN TEXT not null,
    $columnES TEXT not null,
    $columnFR TEXT not null,
    $columnIT TEXT not null,
    $columnJA TEXT not null,
    $columnKO TEXT not null,
    $columnPT TEXT not null,
    $columnRU TEXT not null,
    $columnTR TEXT not null,
    $columnZH TEXT not null,
    $columnZHCN TEXT not null,
    $columnVI TEXT not null,
    $columnHI TEXT not null,
    $columnTH TEXT not null)
    ''';
  }

  @override
  String toString() {
    return 'MaterialDbProvider{id: $id,  key: $key, de: $de, en: $en, es: $es, fr: $fr, it: $it, ja: $ja, ko: $ko, pt: $pt, ru: $ru, tr: $tr, zh: $zh, zhcn: $zhcn vi: $vi hi:$hi}';
  }

  TranslateDbProvider.fromMap(Map map) {
    id = map[columnId];
    key = map[columnKey];
    de = map[columnDE];
    en = map[columnEN];
    es = map[columnES];
    fr = map[columnFR];
    it = map[columnIT];
    ja = map[columnJA];
    ko = map[columnKO];
    pt = map[columnPT];
    ru = map[columnRU];
    tr = map[columnTR];
    zh = map[columnZH];
    zhcn = map[columnZHCN];
    vi = map[columnVI];
    hi = map[columnHI];
    th = map[columnTH];
  }

  Future<TranslateDbProvider>? queryTranslate(String key) async {
    var db = await getDataBase();
    var map = await db.query(myTableName, where: "key = ?", whereArgs: [key]);

    if (map.isNotEmpty) {
      return TranslateDbProvider.fromMap(map.first);
    }
    return null;
  }
}
