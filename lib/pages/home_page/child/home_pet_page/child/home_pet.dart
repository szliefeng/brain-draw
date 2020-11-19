import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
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
    return Transform.translate(
      offset: Offset(0, 95.tws_1_5),
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () => _controller?.playWave(),
        child: Container(
          width: 360.tws_1_5,
          height: 360.tws_1_5,
          child: PetAnimWidget(
            controller: _controller,
          ),
        ),
      ),
    );
  }
}
