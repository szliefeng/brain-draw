import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:xml/xml.dart' as xml;

class PeopleSvgPath {
late   String bgSvgPath;
late   String normalFaceSvgPath;
late   String foreSvgPath;
late   String arrestFaceSvgPath; //被逮捕
late   String wrongedFaceSvgPath; //被冤枉

late   bool hasFore;

late   String _width;
late   String _height;
late   String _viewBox;
late   String _xmlns;

  PeopleSvgPath.name({required String name, this.hasFore = true, required int normalFace, int arrestFace = 1, int wrongedFace = 1})
      : this.bgSvgPath = 'assets/people/$name\_bg.svg',
        this.normalFaceSvgPath = 'assets/people/face_normal_$normalFace.svg',
        this.foreSvgPath = 'assets/people/$name\_fore.svg',
        this.arrestFaceSvgPath = 'assets/people/face_arrest_$arrestFace.svg',
        this.wrongedFaceSvgPath = 'assets/people/face_wronged_$wrongedFace.svg';

  PeopleSvgPath.fromJson(Map<String, dynamic> json) {
    this.bgSvgPath = json['bgSvgPath'];
    this.normalFaceSvgPath = json['normalFaceSvgPath'];
    this.foreSvgPath = json['foreSvgPath'];
    this.arrestFaceSvgPath = json['arrestFaceSvgPath'];
    this.wrongedFaceSvgPath = json['wrongedFaceSvgPath'];
    this.hasFore = json['hasFore'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bgSvgPath'] = this.bgSvgPath;
    data['normalFaceSvgPath'] = this.normalFaceSvgPath;
    data['foreSvgPath'] = this.foreSvgPath;
    data['arrestFaceSvgPath'] = this.arrestFaceSvgPath;
    data['wrongedFaceSvgPath'] = this.wrongedFaceSvgPath;
    data['hasFore'] = this.hasFore;
    return data;
  }

  Future<String> getNormalSvg() async {
    return _compose([bgSvgPath, normalFaceSvgPath, if (hasFore) foreSvgPath]);
  }

  Future<String> getArrestSvg() async {
    return await _compose([bgSvgPath, arrestFaceSvgPath, if (hasFore) foreSvgPath]);
  }

  Future<String> getWrongedSvg() async {
    return await _compose([bgSvgPath, wrongedFaceSvgPath, if (hasFore) foreSvgPath]);
  }

  Future<String> _compose(List<String> svgPathList) async {
    List<String> list = [];

    for (String path in svgPathList) {
      list.add(await _getChild(path));
    }

    var sb = StringBuffer();
    sb.write('<svg width="$_width" height="$_height" viewBox="$_viewBox" xmlns="$_xmlns">');

    list.forEach((element) => sb.write(element));

    sb.write('</svg>');

    return sb.toString();
  }

  Future<String> _getChild(String path) async {
    var str = await rootBundle.loadString(path);

    var xmlDocument = xml.XmlDocument.parse(str);

    //获取原始svg的数据
    _width = _getElementAttribute(xmlDocument.rootElement, attributeName: 'width') ?? '';
    _height = _getElementAttribute(xmlDocument.rootElement, attributeName: 'height') ?? '';
    _viewBox = _getElementAttribute(xmlDocument.rootElement, attributeName: 'viewBox') ?? '';
    _xmlns = _getElementAttribute(xmlDocument.rootElement, attributeName: 'xmlns') ?? '';

    return xmlDocument.rootElement.children.map((xmlNode) => xmlNode.toString()).join('');
  }

  String? _getElementAttribute(xml.XmlNode node, {String attributeName = 'id'}) {
    return node.attributes.where((element) => element.name.local == attributeName)?.first?.value ?? null;
  }
}
