import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flare_flutter/flare.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flare_dart/actor_node_solo.dart';

const String ANIM_IDLE = '呼吸';
const String ANIM_WAVE = '挥手';

class PetDuckAnimController extends FlareControls {
  ActorNodeSolo _clothesNode;
  ActorNodeSolo _leftSleeveNode;
  ActorNodeSolo _rightSleeveNode;
  ActorNodeSolo _glassesNode;
  ActorNodeSolo _hatNode;

  final PetModel _petModel;
  final bool wave;

  PetDuckAnimController(this._petModel, {this.wave = false});

  @override
  bool advance(FlutterActorArtboard artboard, double elapsed) {
    // _petModel?.selectDecorationMap?.forEach((key, value) {
    //   if (key == PET_HAT) {
    //   } else if (key == PET_CLOTHES) {
    //     _setClothesIndex(2);
    //   } else if (key == PET_GLASSES) {}
    // });

    _setClothesIndex(1);

    return super.advance(artboard, elapsed);
  }

  @override
  void initialize(FlutterActorArtboard artboard) {
    super.initialize(artboard);

    _clothesNode = artboard.getNode('衣服');
    _leftSleeveNode = artboard.getNode('左袖子');
    _rightSleeveNode = artboard.getNode('右袖子');
    _glassesNode = artboard.getNode('眼镜');
    _hatNode = artboard.getNode('帽子');
  }

  void _setClothesIndex(int index) {
    if (_clothesNode == null) return;

    if (index <= _clothesNode.children.length && (_clothesNode.activeChildIndex != index || _leftSleeveNode.activeChildIndex != index || _rightSleeveNode.activeChildIndex != index)) {
      _clothesNode.setActiveChildIndex(index);
      _leftSleeveNode.setActiveChildIndex(index);
      _rightSleeveNode.setActiveChildIndex(index);

      if (wave) play(ANIM_WAVE);
    }
  }

  void playWave() {
    play(ANIM_WAVE);
  }
}
