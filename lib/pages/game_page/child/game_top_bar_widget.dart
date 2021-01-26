import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/story_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/pages/game_page/child/game_story_progress.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/game_light_num_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GameTopBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    return Container(
      height: 66.w,
      child: Stack(
        children: [
          Selector2<PetModel, GameModel, Tuple2<bool, bool>>(
            builder: (_, tuple, child) => Row(
              children: [
                if (tuple.item1 && !tuple.item2) _GameTopBarEmpty(),
                if (!tuple.item1)
                  Align(
                    alignment: Alignment(0.0, -0.28),
                    child: _GameTopBarSetting(),
                  ),
                SizedBox(
                  width: 16.w,
                ),
                Expanded(
                    child: model.gameMode == storyMode
                        ? Selector<GameModel, int>(
                            selector: (context, model) => (model.baseGame as StoryDrawImpl).storySchedule,
                            builder: (context, schedule, child) => GameStoryProgress(
                                schedule: schedule, gameStoryBean: (model.baseGame as StoryDrawImpl).gameStory))
                        : SizedBox()),
                if (tuple.item1)
                  Align(
                    alignment: Alignment(0.0, -0.28),
                    child: _GameTopBarSetting(),
                  ),
                SizedBox(width: 16.w),
                Align(alignment: Alignment(0.0, -0.55), child: GameLightNumWidget(isClick: true)),
                SizedBox(width: 14.w),
              ],
            ),
            selector: (_, model, gameModel) => Tuple2(model.isComplete ?? false, gameModel.isPetLeaving),
          ),
          if (model.gameMode != storyMode)
            Align(
              alignment: Alignment(0.0, -0.1),
              child: GameLevelTitle(),
            ),
        ],
      ),
    );
  }
}

class GameLevelTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, Tuple2<int, int>>(
      selector: (context, model) => Tuple2(model.customsPass, model.gameMode),
      builder: (context, tuple, child) => Text(
        tuple.item2 == petRewardedLevelMode ? S.of(context).pet_level : S.of(context).game_level(tuple.item1 + 1),
        style: TextStyle(fontSize: 22.sp, color: Color(0xff2b2b2b), fontWeight: FontWeight.w900),
      ),
    );
  }
}

class _GameTopBarEmpty extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 76.w, height: 60.w);
  }
}

class _GameTopBarSetting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        showGameSettingDialog(context, level: model.gameMode == normalMode ? model.customsPass : null,
            exitGameCall: () {
          model.onTopBack();
        });
      },
      child: Padding(
        padding: EdgeInsets.only(left: 16.w),
        child: Image.asset(
          R.assetsImagesGameTopBarSetting,
          width: 42.w,
          height: 42.w,
        ),
      ),
    );
  }
}

class GameTopArea extends StatefulWidget {
  @override
  _GameTopAreaState createState() => _GameTopAreaState();
}

class _GameTopAreaState extends State<GameTopArea> {

  var sceneLevel = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      var spUtil = await SpUtil.instance;
      setState(() {
        sceneLevel = spUtil.getInt(SharedPreferencesKeys.sceneLevel) ?? 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Selector2<PetModel, GameModel, Tuple2<bool, GameProfileBean>>(
      selector: (_, petModel, model) => Tuple2((petModel.isComplete ?? false) && !model.isEraseMode && model.isPetLeaving, model.gameProfile),
      builder: (_, tuple, child) => AnimatedSwitcher(
            duration: Duration(milliseconds: 500),
            child: tuple.item1 && tuple.item2 != null ? GestureDetector(
                onTap: () {
                  FeedbackUtil.click();
                  Provider.of<GameModel>(context, listen: false).onAnswerTip();
                },
                child: Container(
                  padding: EdgeInsets.only(left: 2.w),
                  width: 79.w,
                  height: 84.w,
                  alignment: Alignment(-0.2, 0.5),
                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(tuple.item2.isScopeDetection ?R.assetsImagesHomeTopRedArea
                    : R.assetsImagesHomeTopYellowArea,))),
                  child: StrokeTextWidget(
                    text: '$sceneLevel',
                    fontSize: 14.sp,
                    fontFamily: '',
                    fontWeight: FontWeight.w900,
                  )
                ),
              ) : SizedBox.shrink(),
          )
    );
  }
}
