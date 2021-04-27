import 'dart:convert';

import 'package:flutter/material.dart';

void main(){
  var map = {};

  map.forEach((key, value) {
    // debugPrint('$key');
    debugPrint('${value.replaceAll('\n', '\\n')}');
  });
}