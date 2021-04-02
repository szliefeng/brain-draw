enum GameStatus { normal, error, correct }

enum DrawTipStatus { noTip, wrong, correctButLocationWrong }

const int normalMode = 1;

const int storyMode = 2;

const int detectiveMode = 4;

const int petRewardedLevelMode = 8;

const int eraseMode = 9;

const int brushRewarded = 5;

const int petRewarded = 6;

const int storeRewarded = 7;

///答案框路径
const String pathRangeBox =
    "M32.75,16.25a4136.18,4136.18,0,0,1,454.5,0c8.6.5,15.9,6.55,16.3,13.53a4111.85,4111.85,0,0,1,0,460.44c-.4,7-7.72,13-16.3,13.53a4136.18,4136.18,0,0,1-454.5,0c-8.6-.5-15.9-6.56-16.3-13.53a4111.85,4111.85,0,0,1,0-460.44C16.84,22.8,24.15,16.75,32.75,16.25Z";

///表示brainDraw 模式提示次数
const int hintCountConfig = 3;

const int eraseTipCount = 1;

//测试识别
const bool TEST_DETECT = false;

///无操作时间
const int noOperationShakeTime = 5;

///20s无操作显示宠物的通知
const int noOperationShowPetNotificationTime = 20;

///从第二笔开始抖动
const int fewStrokesBeganToWobble = 2;

/// 显示超过多少比例的标签
const Map<int,String> levelPlayerData = {
  7 : "9",
  14 : "21",
  21 : "29",
  28 : "35",
  35 : "40",
  42 : "46",
  51 : "51",
  60 : "60",
  69 : "68",
  78 : "75",
  87 : "83",
  94 : "90",
};

///设置8s后隐藏
const int delayHideLevelTime = 9;

///计时模式为60s
const int gameTimingTime = 60;



/// 插入到前面擦的关卡数
const int insertToFrontEraseLevel = 40;
/// 原画画的教程 依次往后推
const int drawTutorialAddLevel = insertToFrontEraseLevel;
/// 默认奖励的关卡 原2（第3关）  从0开始
const int defaultRewardedLevel = insertToFrontEraseLevel + 2;
/// 奖励关卡推迟60关
const int minRewardedLevel = insertToFrontEraseLevel + 3;
/// 63关后才出现宠物挑战关卡的弹框
const int minPetRewardedLevel = insertToFrontEraseLevel + 3;
/// 解锁推迟
const int lockModeAddLevel = insertToFrontEraseLevel;
