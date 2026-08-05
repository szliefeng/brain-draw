import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flare_flutter/base/actor_node_solo.dart';
import 'package:flare_flutter/flare.dart';
import 'package:flare_flutter/flare_controls.dart';

const String ANIM_IDLE = '呼吸';
const String ANIM_WAVE = '挥手';

typedef GetBrandIndex = int Function();

class PetDuckAnimController extends FlareControls {
  ActorNodeSolo? _clothesNode;
late   ActorNodeSolo _leftSleeveNode;
late   ActorNodeSolo _rightSleeveNode;
  ActorNodeSolo? _glassesNode;
  ActorNodeSolo? _hatNode;

  ActorNodeSolo? _brandNode;

  final PetModel _petModel;
  final bool wave;
  final GetBrandIndex? getBrandIndex;

  PetDuckAnimController(this._petModel, {this.wave = true, this.getBrandIndex});

  @override
  bool advance(FlutterActorArtboard artboard, double elapsed) {
    if (_petModel?.decoration != null) {
      _setHatIndex(_petModel.decoration.hatIndex);
      _setClothesIndex(_petModel.decoration.clothesIndex);
      _setGlassesIndex(_petModel.decoration.glassesIndex);
    }

    _setBrandIndex(getBrandIndex?.call() ?? 0);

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
    _brandNode = artboard.getNode('牌子');
  }

  void _setClothesIndex(int index) {
    if (_clothesNode == null) return;

    if (index <= _clothesNode!.children!.length && (_clothesNode!.activeChildIndex != index || _leftSleeveNode.activeChildIndex != index || _rightSleeveNode.activeChildIndex != index)) {
      _clothesNode!.setActiveChildIndex(index);
      _leftSleeveNode.setActiveChildIndex(index);
      _rightSleeveNode.setActiveChildIndex(index);

      if (wave) play(ANIM_WAVE);
    }
  }

  void _setGlassesIndex(int index) {
    if (_glassesNode == null) return;

    if (index <= _glassesNode!.children!.length && _glassesNode!.activeChildIndex != index) {
      _glassesNode!.setActiveChildIndex(index);

      if (wave) play(ANIM_WAVE);
    }
  }

  void _setHatIndex(int index) {
    if (_hatNode == null) return;

    if (index <= _hatNode!.children!.length && _hatNode!.activeChildIndex != index) {
      _hatNode!.setActiveChildIndex(index);

      if (wave) play(ANIM_WAVE);
    }
  }

  void _setBrandIndex(int index) {
    if (_brandNode == null) return;

    if (index <= _brandNode!.children!.length && _brandNode!.activeChildIndex != index) {
      _brandNode!.setActiveChildIndex(index);
    }
  }

  void playWave() {
    play(ANIM_WAVE);
  }
}
