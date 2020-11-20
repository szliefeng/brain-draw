enum GameStatus { normal, error, correct }

enum DrawTipStatus { noTip, wrong, correctButLocationWrong }

const int normalMode = 1;

const int storyMode = 2;

const int ballsMode = 3;

const int detectiveMode = 4;

const int brushRewarded = 5;

const int petRewarded = 6;

const int storeRewarded = 7;

///答案框路径
const String pathRangeBox =
    "M32.75,16.25a4136.18,4136.18,0,0,1,454.5,0c8.6.5,15.9,6.55,16.3,13.53a4111.85,4111.85,0,0,1,0,460.44c-.4,7-7.72,13-16.3,13.53a4136.18,4136.18,0,0,1-454.5,0c-8.6-.5-15.9-6.56-16.3-13.53a4111.85,4111.85,0,0,1,0-460.44C16.84,22.8,24.15,16.75,32.75,16.25Z";

///表示brainDraw 模式提示次数
const int hintCountConfig = 3;

///表示球球模式下的提示次数
const int ballsCountConfig = 2;

//测试识别
const bool TEST_DETECT = false;

///无操作时间
const int noOperationShakeTime = 5;

///20s无操作显示宠物的通知
const int noOperationShowPetNotificationTime = 20;

///从第二笔开始抖动
const int fewStrokesBeganToWobble = 2;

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
const int delayHideLevelTime = 8;

///计时模式为60s + 1s的缓冲
const int gameTimingTime = 61;