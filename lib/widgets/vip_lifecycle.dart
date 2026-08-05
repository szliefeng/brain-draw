import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class VipLifecycle extends StatefulWidget {
  final Widget child;

  VipLifecycle({required this.child});

  @override
  _VipLifecycleState createState() => _VipLifecycleState();
}

class _VipLifecycleState extends State<VipLifecycle> {
late   PayModel _payModel;

  @override
  void initState() {
    _payModel = Provider.of<PayModel>(context, listen: false)..inVipPage = true;
    super.initState();
  }

  @override
  void dispose() {
    _payModel.inVipPage = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
