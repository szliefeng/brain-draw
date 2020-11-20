import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/pet_anim_controller.dart';
import 'package:bestBrain/widgets/pet_anim_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class HomePet extends StatefulWidget {
  @override
  _HomePetState createState() => _HomePetState();
}

class _HomePetState extends State<HomePet> with RouteAware, RouteObserverMixin {
  PetDuckAnimController _controller;
  HomeModel _model;

  @override
  void initState() {
    super.initState();
    _controller = PetDuckAnimController(Provider.of<PetModel>(context, listen: false));
    _model = Provider.of<HomeModel>(context, listen: false)..setPetDuckAnimController(_controller);
  }

  @override
  void didPopNext() {
    super.didPopNext();
    _controller?.playWave();
  }

  @override
  void dispose() {
    _model?.setPetDuckAnimController(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => _controller?.playWave(),
      child: Container(
        width: 360.tws_1_5,
        height: 360.tws_1_5,
        child: Stack(
          children: <Widget>[
            PetAnimWidget(
              controller: _controller,
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Selector<HomeSceneModel, bool>(
                builder: (_, showFore, child) => AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: showFore ? _Fore() : SizedBox.shrink(),
                ),
                selector: (_, model) => model.scene.showFore,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Fore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, 19.tws_1_5),
      child: Image.asset(
        R.assetsImagesIcHomePetFore,
        width: 143.3.tws_1_5 * 2,
      ),
    );
  }
}
