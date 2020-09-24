import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/pages/home_page/detective/home_detective_bg.dart';
import 'package:bestBrain/pages/home_page/detective/home_detective_content.dart';
import 'package:bestBrain/pages/home_page/home_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:tuple/tuple.dart';

class HomeDetectivePageView extends StatefulWidget {
  @override
  _HomeDetectivePageViewState createState() => _HomeDetectivePageViewState();
}

class _HomeDetectivePageViewState extends State<HomeDetectivePageView> with RouteAware, RouteObserverMixin {
  @override
  void didPopNext() {
    //从下一个路由回来
    Provider.of<HomeDetectiveModel>(context, listen: false).logic.checkChange();
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<HomeDetectiveModel>(context, listen: false).setContext(context);

    return HomeDetectiveBg(
      child: SafeArea(
        child: Stack(
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(top: 60, bottom: 40),
              child: HomeDetectiveContent(),
            ),
            HomeTopBar(),
            Align(
              alignment: Alignment.centerLeft,
              child: RaisedButton(onPressed: () async{
                var sp = await SpUtil.instance;
                var customsPass = sp.getInt(SharedPreferencesKeys.detectiveCustomsPass) ?? 0;

                await sp.putInt(SharedPreferencesKeys.detectiveCustomsPass, (customsPass +1) % gameDetectiveList.length);

                Provider.of<HomeDetectiveModel>(context, listen: false).logic.checkChange();

              }),
            ),
          ],
        ),
      ),
    );
  }
}
