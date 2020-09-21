typedef _BuildText = String Function();
class BuildText{
  _BuildText _build;
  String get value => _build();

  BuildText(this._build);
}