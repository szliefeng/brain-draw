enum GameStatus { normal, error, correct }

enum DrawTipStatus { noTip, wrong, correctButLocationWrong }

enum GameMode{normal,story}

///答案框路径
const String pathRangeBox =
    "M32.75,16.25a4136.18,4136.18,0,0,1,454.5,0c8.6.5,15.9,6.55,16.3,13.53a4111.85,4111.85,0,0,1,0,460.44c-.4,7-7.72,13-16.3,13.53a4136.18,4136.18,0,0,1-454.5,0c-8.6-.5-15.9-6.56-16.3-13.53a4111.85,4111.85,0,0,1,0-460.44C16.84,22.8,24.15,16.75,32.75,16.25Z";

///表示提示次数
const int hintCountConfig = 3;

//测试识别
const bool TEST_DETECT = false;

///无操作时间
const int noOperationTime = 5;

///从第二笔开始抖动
const int fewStrokesBeganToWobble = 2;