import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:tuple/tuple.dart';

class HomeDetectivePageView extends StatefulWidget {
  @override
  _HomeDetectivePageViewState createState() => _HomeDetectivePageViewState();
}

class _HomeDetectivePageViewState extends State<HomeDetectivePageView> with RouteAware, RouteObserverMixin{

  @override
  void didPopNext() {
    //从下一个路由回来
    Provider.of<HomeDetectiveModel>(context, listen: false).logic.checkChange();
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<HomeDetectiveModel>(context, listen: false)..setContext(context);

    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Selector<HomeDetectiveModel, Tuple2>(
            builder: (_, tuple, child) {
              var gameDetectiveBean = tuple.item1;
              var customsPass = tuple.item2;

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text('$customsPass'),
                  Text(gameDetectiveBean?.title?.value ?? ''),
                ],
              );
            },
            selector: (_, model) => Tuple2(model.gameDetectiveBean, model.customsPass),
          ),
          RaisedButton(
            onPressed: () => model.logic.startDetective(),
            child: Text('start'),
          ),
        ],
      ),
    );
  }
}
