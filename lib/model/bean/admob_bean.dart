
class AdMob{
  bool _show_banner;
  bool _show_insert_ad;
  bool _show_rewarded_ad;
  int _insert_ad_offset_time;
  int _rewarded_ad_offset_time;
  List<String> _block_ad_version_name;
  int _type;

  AdMob(this._show_banner, this._show_insert_ad, this._show_rewarded_ad, this._insert_ad_offset_time, this._rewarded_ad_offset_time, this._block_ad_version_name, this._type);

  AdMob.fromJson(Map<String, dynamic> json) {
    this._show_banner = json['show_banner'];
    this._show_insert_ad = json['show_insert_ad'];
    this._show_rewarded_ad = json['show_rewarded_ad'] ?? true;
    // this._insert_ad_offset_time = json['insert_ad_offset_time'] ?? json['ad_offset_time'];
    this._insert_ad_offset_time = 0;
    this._rewarded_ad_offset_time = json['rewarded_ad_offset_time'] ?? 0;
    List list = json['block_ad_version_name'];
    this._block_ad_version_name = list.map((val)=>val.toString()).toList().cast();
    this._type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['show_banner'] = this.show_banner;
    data['show_insert_ad'] = this.show_insert_ad;
    data['show_rewarded_ad'] = this.show_rewarded_ad;
    data['insert_ad_offset_time'] = this.insert_ad_offset_time;
    data['rewarded_ad_offset_time'] = this.rewarded_ad_offset_time;
    data['block_ad_version_name'] = this.block_ad_version_name;
    data['type'] = this.type;
    return data;
  }

  bool get show_banner => _show_banner;

  bool get show_insert_ad => _show_insert_ad;

  bool get show_rewarded_ad => _show_rewarded_ad;

  int get insert_ad_offset_time => _insert_ad_offset_time;

  int get rewarded_ad_offset_time => _rewarded_ad_offset_time;

  List<String> get block_ad_version_name => _block_ad_version_name;

  int get type => _type;

}