import 'dart:math';
import 'dart:ui';

class Data {
  String? target;
  int? count;
  int? createTime;
  String? locale;
  List<PaintBoardData>? dataList;

  Data({this.target, this.count, this.createTime, this.locale, this.dataList});

  factory Data.fromData(Map json) {
    int count = int.parse(json['count']);

    List<PaintBoardData> list = [];

    Map map = json['data'];
    for (int i = 0; i < count; i++) {
      final data = PaintBoardData.fromData(map['$i']);
      if (data != null) {
        list.add(data);
      }
    }

    return Data(
      target: json['target'],
      count: count,
      createTime: int.parse(json['creat']),
      locale: json['locale'],
      dataList: list,
    );
  }

  String toData() {
    StringBuffer sb = StringBuffer();

    sb.write("{'target':'");
    sb.write(target!.replaceAll(" ", "_"));
    sb.write("\'");
    sb.write(", 'count':'");
    sb.write(count);
    sb.write("\'");
    sb.write(", 'creat':'");
    sb.write(createTime);
    sb.write("\'");
    sb.write(", 'locale':'");
    sb.write(locale);
    sb.write("\'");
    sb.write(", 'random':'");
    sb.write(Random().nextDouble());
    sb.write("\'");
    sb.write(", 'data':{");

    for (int i = 0; i < dataList!.length; i++) {
      PaintBoardData data = dataList![i];

      if (i != 0) sb.write(',');

      sb.write("\'");
      sb.write(i);
      sb.write("\':[");
      sb.write(data.toData());
      sb.write("]");
    }

    sb.write('}');
    sb.write('}');

    return sb.toString();
  }
}

class PaintBoardData {
  //-1 正常画
  int? type;
  int? color;
  double? width;
  List<PointData>? pointList;

  PaintBoardData({this.type, this.color, this.width, this.pointList});

  PaintBoardData.draw({this.color, this.width, this.pointList}) : type = -1;

  static PaintBoardData? fromData(List list) {
    if (list.length < 3) return null;

    List<PointData> pointList = [];

    for (int i = 1; i < list.length / 3; i++) {
      pointList.add(PointData(Offset(list[3 * i].toDouble(), list[3 * i + 1].toDouble()), list[3 * i + 2]));
    }

    return PaintBoardData(type: list[0], color: list[1], width: list[2].toDouble(), pointList: pointList);
  }

  String toData() {
    StringBuffer sb = StringBuffer();
    sb.write(type);
    sb.write(',');
    sb.write(color);
    sb.write(',');
    sb.write(width);

    pointList!.forEach((data) => sb.write(data.toData()));

    return sb.toString();
  }
}

class PointData {
  Offset offset;
  int time;

  PointData(this.offset, this.time);

  String toData() => ',${offset.dx},${offset.dy},$time';
}
