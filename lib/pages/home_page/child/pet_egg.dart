import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PetEgg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, String>(
      builder: (_, image, child) => image == null ? SizedBox.shrink() : _Egg(image),
      selector: (_, model) {
        if (model.isComplete != false) return null;

        if (model.level < petLevelSplit1) {
          return R.assetsImagesPetEgg;
        } else if (model.level < petLevelSplit2) {
          return R.assetsImagesPetEggSplit1;
        } else if (model.level < petLevelSplit3) {
          return R.assetsImagesPetEggSplit2;
        } else {
          return R.assetsImagesPetEggSplit3;
        }
      },
    );
  }
}

class _Egg extends StatefulWidget {
  final String image;

  _Egg(this.image);

  @override
  __EggState createState() => __EggState();
}

class __EggState extends State<_Egg> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  HomeModel _homeModel;

  @override
  void initState() {
    super.initState();

    // _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    //
    // _homeModel = Provider.of<HomeModel>(context, listen: false)..setEggController(_controller);
  }

  @override
  void dispose() {
    // _controller?.dispose();
    // _homeModel.setEggController(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      widget.image,
      width: convertTableWidth(context, 360),
      height: convertTableWidth(context, 360),
      fit: BoxFit.cover,
      alignment: Alignment.topCenter,
    );
  }
}
