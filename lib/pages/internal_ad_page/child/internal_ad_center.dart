import 'dart:io';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/internal_ad_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:provider/provider.dart';

class InternalAdCenter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var adDetailLocal = Provider.of<InternalAdModel>(context, listen: false).adDetailLocal;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _Icon(adDetailLocal.iconPath),
        _Name(adDetailLocal.name),
        SizedBox(height: 5.5.tws_1_5),
        _Desc(adDetailLocal.desc),
        SizedBox(height: 56.5.tws_1_5),
        _Install(),
      ],
    );
  }
}

class _Icon extends StatelessWidget {
  final String image;

  _Icon(this.image);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 196.tws_1_5,
      height: 196.tws_1_5,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcInternalIconBg)),
      ),
      alignment: Alignment.center,
      padding: EdgeInsets.only(bottom: 3.tws_1_5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23.tws_1_5),
        child: Image.file(
          File(image),
          width: 141.tws_1_5,
          height: 141.tws_1_5,
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}

class _Name extends StatelessWidget {
  final String name;

  _Name(this.name);

  @override
  Widget build(BuildContext context) {
    return Text(
      name,
      style: TextStyle(color: HexColor('#23272D'), fontSize: 23, fontWeight: FontWeight.bold),
    );
  }
}

class _Desc extends StatelessWidget {
  final String desc;

  _Desc(this.desc);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.tws_1_5),
      child: Text(
        desc,
        style: TextStyle(color: Colors.black, fontSize: 16),
      ),
    );
  }
}

class _Install extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: ()=> Provider.of<InternalAdModel>(context, listen: false).logic.onInstall(),
      child: Container(
        width: 140.tws_1_5,
        height: 56.tws_1_5,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcInternalInstallBg)),
        ),
        alignment: Alignment(0, -0.1),
        child: StrokeTextWidget(
          text: S.of(context).goPlay,
          fontSize: 26,
        ),
      ),
    );
  }
}
