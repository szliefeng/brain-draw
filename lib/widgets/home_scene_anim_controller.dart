import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flare_flutter/base/actor_node_solo.dart';
import 'package:flare_flutter/flare.dart';
import 'package:flare_flutter/flare_controls.dart';

typedef GetSceneLevel = int Function();
typedef GetPetRewardCount = int Function();

class HomeSceneAnimController extends FlareControls {
  final GetSceneLevel? getSceneLevel;
  final GetPetRewardCount? getPetRewardCount;

  ActorNodeSolo? _sceneLevelNode;
  List<ActorNodeSolo>? _petRewardNodeList;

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

    _sceneLevelNode = artboard.getNode<ActorNodeSolo>('场景等级')!;

    _petRewardNodeList = [
      artboard.getNode<ActorNodeSolo>('01')!,
      artboard.getNode<ActorNodeSolo>('02')!,
      artboard.getNode<ActorNodeSolo>('03')!,
      artboard.getNode<ActorNodeSolo>('04')!,
      artboard.getNode<ActorNodeSolo>('05')!,
      artboard.getNode<ActorNodeSolo>('06')!,
      artboard.getNode<ActorNodeSolo>('07')!,
      artboard.getNode<ActorNodeSolo>('08')!,
      artboard.getNode<ActorNodeSolo>('09')!,
      artboard.getNode<ActorNodeSolo>('010')!,
    ];
  }

  void _setSceneLevelIndex(int index) {
    if (_sceneLevelNode == null) return;

    if (index <= _sceneLevelNode!.children!.length && _sceneLevelNode!.activeChildIndex != index) {
      _sceneLevelNode!.setActiveChildIndex(index);
    }
  }

  void _setPetRewardCount(int count) {
    final list = _petRewardNodeList;
    if (list == null) return;

    for (int i = 0; i < list.length; i++) {
      var index = i < count ? 1 : 0;

      if (index <= list[i].children!.length && list[i].activeChildIndex != index) {
        list[i].setActiveChildIndex(index);
      }
    }
  }
}
