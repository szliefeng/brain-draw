import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

class AdShowPointWidget extends StatefulWidget {
  AdShowPointWidget({this.adType, this.adPosition, this.child});

  final String? adType;
  final String? adPosition;
  final Widget? child;

  @override
  _AdShowPointWidgetState createState() => _AdShowPointWidgetState();
}

class _AdShowPointWidgetState extends State<AdShowPointWidget> with RouteAware, RouteObserverMixin {

  @override
  void initState() {
    super.initState();
    _setAdPoint();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    _setAdPoint();
  }

  void _setAdPoint(){
    BuriedPointUtils.instance.gtAdButtonShow(widget.adType!, widget.adPosition!);
  }

  @override
  Widget build(BuildContext context) {
    return widget.child!;
  }
}

