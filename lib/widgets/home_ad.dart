import 'dart:io';

import 'package:bestBrain/model/provider/ad_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/model/bean/ad_detail_local.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

class HomeAd extends StatefulWidget {
  @override
  _HomeAdState createState() => _HomeAdState();
}

class _HomeAdState extends State<HomeAd> with WidgetsBindingObserver, RouteAware, RouteObserverMixin {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      Provider.of<AdModel>(context, listen: false).logic.updateHomeAd();
    } else if (state == AppLifecycleState.inactive) {}
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didPush() {
    //打开当前路由
  }

  @override
  void didPopNext() {
    //从下一个路由回到当前路由 （从下一个页面或dialog返回）
    Provider.of<AdModel>(context, listen: false).logic.updateHomeAd();
  }

  @override
  void didPushNext() {
    //打开了下一个路由 （新的页面或dialog）
  }

  @override
  void didPop() {
    //退出当前路由
  }

  @override
  Widget build(BuildContext context) {
    return Selector<AdModel, AdDetailLocal>(
        builder: (context, homeAd, child) => homeAd == null
            ? Container()
            : Offstage(
                offstage: Provider.of<PayModel>(context).isPayRemoveAd,
                child: InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    MusicPlayUtil.playButtonMusic(context);
                    Provider.of<AdModel>(context, listen: false).logic.onHomeClickAd(homeAd);
                  },
                  child: Container(
                    width: 98,
                    height: 153,
                    child: Stack(
                      children: <Widget>[
                        Positioned.fill(child: Image.asset(R.assetsImagesHomeAdBg)),
                        Positioned(
                          top: 48,
                          left: 9,
                          right: 9,
                          child: Image.file(
                            File(homeAd.iconPath),
                            fit: BoxFit.fill,
                            width: 80,
                            height: 80,
                          ),
                        ),
                        Positioned(
                          top: 48,
                          right: 9,
                          child: Image.asset(R.assetsImagesHomeAdTag, width: 31, height: 31),
                        ),
                        Positioned(
                          bottom: 5,
                          left: 0,
                          right: 0,
                          child: Text(
                            homeAd.name,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 14,
                                color: Color(0xff23272D),
                                fontWeight: getFontWeight(context),
                                fontFamily: getFamilyName(context)),
                          ),
                        )
                      ],
                    ),
                  ),
                )),
        selector: (context, model) => model.homeAdDetail);
  }
}
