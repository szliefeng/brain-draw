import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/setting_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/show_interstitial_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTopBar extends StatefulWidget {
  @override
  _HomeTopBarState createState() => _HomeTopBarState();
}

class _HomeTopBarState extends State<HomeTopBar> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<HomeModel, bool>(
        selector: (context, model) => model.isShrinkageTopBar,
        builder: (context, isShrinkageTopBar, child) => AnimatedContainer(
          duration: Duration(milliseconds: 250),
          height: isShrinkageTopBar ? 0 : 60,
          alignment: Alignment.center,
          child: Row(
            children: <Widget>[
              SizedBox(width: 16),
              ClickScaleWidget(
                  onTap: () async {
                    umengEvent(name: "click_setting");
                    MusicPlayUtil.playButtonMusic(context);
                    await Provider.of<ShowInterstitialModel>(context, listen: false).showInterstitial(context);
                    showSettingDialog(context);
                  },
                  scale: 0.9,
                  width: 44,
                  height: 44,
                  child: Image.asset(R.assetsImagesHomeSetting)),
              Spacer(),
              ClickScaleWidget(
                  onTap: () async {
                    umengEvent(name: "click_pen_list");
                    MusicPlayUtil.playButtonMusic(context);
                    PageConfig.instance.startBrushListPage(context);
                  },
                  scale: 0.9,
                  width: 38,
                  height: 38,
                  child: Image.asset(R.assetsImagesHomeTopBarPen)),
              SizedBox(width: 13),
              ClickScaleWidget(
                  onTap: () async {
                    MusicPlayUtil.playButtonMusic(context);
                    PageConfig.instance.startSignInPage(context);
                  },
                  scale: 0.9,
                  width: 38,
                  height: 38,
                  child: Image.asset(R.assetsImagesHomeTopBarSignin)),
              SizedBox(width: 13),
              ClickScaleWidget(
                  onTap: () async {
                    umengEvent(name: "home_click_store_page");
                    MusicPlayUtil.playButtonMusic(context);
                    Provider.of<GlobalModel>(context, listen: false).isGameToStore = false;
                    PageConfig.instance.startStorePage(context);
                  },
                  scale: 0.9,
                  width: 38,
                  height: 38,
                  child: Image.asset(R.assetsImagesHomeTopBarStore)),
              SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }
}
