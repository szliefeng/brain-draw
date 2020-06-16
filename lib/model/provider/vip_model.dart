import 'package:bestBrain/model/logic/vip_logic.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class VipModel with ChangeNotifier {
  BuildContext context;

  VipLogic logic;

  PayModel payModel;

  //是否可以关闭
  bool isCloseEnable = false;

  VipModel() {
    logic = VipLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.payModel = Provider.of<PayModel>(context, listen: false);

      logic.delayShowClose();
    }
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic.dispose();
    super.dispose();
  }
}
