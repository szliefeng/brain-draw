import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flare_dart/actor_node_solo.dart';
import 'package:flare_flutter/flare.dart';
import 'package:flare_flutter/flare_controls.dart';

typedef GetSceneLevel = int Function();

class HomeSceneAnimController extends FlareControls {
  ActorNodeSolo _sceneLevelNode;

  final GetSceneLevel getSceneLevel;

  HomeSceneAnimController({this.getSceneLevel});

  @override
  bool advance(FlutterActorArtboard artboard, double elapsed) {
    _setSceneLevelIndex(getSceneLevel?.call() ?? 0);

    return super.advance(artboard, elapsed);
  }

  @override
  void initialize(FlutterActorArtboard artboard) {
    super.initialize(artboard);

    _sceneLevelNode = artboard.getNode('场景等级');
  }

  void _setSceneLevelIndex(int index) {
    if (_sceneLevelNode == null) return;

    if (index <= _sceneLevelNode.children.length && _sceneLevelNode.activeChildIndex != index) {
      _sceneLevelNode.setActiveChildIndex(index);
    }
  }
}
