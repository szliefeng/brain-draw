import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:bestBrain/widgets/pet_anim_controller.dart';
import 'package:bestBrain/widgets/pet_anim_widget.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

class HomePet extends StatefulWidget {
  @override
  _HomePetState createState() => _HomePetState();
}

class _HomePetState extends State<HomePet> with RouteAware, RouteObserverMixin {
late   PetDuckAnimController _controller;
late   HomeModel _model;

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
    _model?.setPetDuckAnimController(null!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        _controller?.playWave();
        PageConfig.instance.startDuckGradePage(context);
      },
      child: Container(
        width: 360.tws_1_5,
        height: 360.tws_1_5,
        child: Selector<HomeSceneModel, bool>(
          builder: (_, showFore, child) => Stack(
            alignment: Alignment.center,
            children: <Widget>[
              if (!showFore)
                Positioned(
                  bottom: 26.tws_1_5,
                  child: Image.asset(
                    R.assetsImagesIcPetShadow,
                    width: 122.tws_1_5 * 1.4,
                  ),
                ),
              ClipRect(
                clipper: _Clipper(showFore),
                child: PetAnimWidget(
                  controller: _controller,
                ),
              ),
              Positioned(
                bottom: 80.tws_1_5,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: showFore ? _Fore() : SizedBox.shrink(),
                ),
              ),
            ],
          ),
          selector: (_, model) => model.scene.showFore,
        ),
      ),
    );
  }
}

class _Fore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 133.5.tws_1_5 * 2,
      height: 22.tws_1_5 * 2,
      child: FlareActor(
        'assets/animations/water_ripple.flr',
        animation: '1',
        fit: BoxFit.fitWidth,
        shouldClip: false,
        antialias: true,
      ),
    );
  }
}

class _Clipper extends CustomClipper<Rect> {
  final bool showFore;

  _Clipper(this.showFore);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, -size.height, size.width, showFore ? size.height * 0.75 : size.height);
  }

  @override
  bool shouldReclip(_Clipper oldClipper) => oldClipper.showFore != showFore;
}
