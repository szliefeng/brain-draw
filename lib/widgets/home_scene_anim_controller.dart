import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flare_dart/actor_node_solo.dart';
import 'package:flare_flutter/flare.dart';
import 'package:flare_flutter/flare_controls.dart';

typedef GetSceneLevel = int Function();
typedef GetPetRewardCount = int Function();

class HomeSceneAnimController extends FlareControls {
  final GetSceneLevel getSceneLevel;
  final GetPetRewardCount getPetRewardCount;

  ActorNodeSolo _sceneLevelNode;
  List<ActorNodeSolo> _petRewardNodeList;

  HomeSceneAnimController({this.getSceneLevel, this.getPetRewardCount});

  @override
  bool advance(FlutterActorArtboard artboard, double elapsed) {
    _setSceneLevelIndex(getSceneLevel?.call() ?? 0);
    _setPetRewardCount(getPetRewardCount?.call() ?? 0);

    return super.advance(artboard, elapsed);
  }

  @override
  void initialize(FlutterActorArtboard artboard) {
    super.initialize(artboard);

    _sceneLevelNode = artboard.getNode('场景等级');

    _petRewardNodeList = [
      artboard.getNode('01'),
      artboard.getNode('02'),
      artboard.getNode('03'),
      artboard.getNode('04'),
      artboard.getNode('05'),
      artboard.getNode('06'),
      artboard.getNode('07'),
      artboard.getNode('08'),
      artboard.getNode('09'),
      artboard.getNode('010'),
    ];
  }

  void _setSceneLevelIndex(int index) {
    if (_sceneLevelNode == null) return;

    if (index <= _sceneLevelNode.children.length && _sceneLevelNode.activeChildIndex != index) {
      _sceneLevelNode.setActiveChildIndex(index);
    }
  }

  void _setPetRewardCount(int count) {
    if (_petRewardNodeList == null) return;

    for (int i = 0; i < _petRewardNodeList.length; i++) {
      var index = i < count ? 1 : 0;

      if (index <= _petRewardNodeList[i].children.length && _petRewardNodeList[i].activeChildIndex != index) {
        _petRewardNodeList[i].setActiveChildIndex(index);
      }
    }
  }
}
