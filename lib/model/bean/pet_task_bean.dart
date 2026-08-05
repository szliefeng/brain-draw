class PetTaskBean {
  final String? taskTitle;
  final String? taskName;
  final String? taskImage;
  final Duration? time;
  final int? rewardLight;
  final int? rewardCoin;

  ///1 表示家庭任务， 2表示特别任务
  final int? type;

  const PetTaskBean({this.taskName, this.taskTitle, this.taskImage, this.time, this.rewardLight, this.rewardCoin, this.type});
}
