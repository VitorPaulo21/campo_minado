import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DepthBorder extends Border {
  DepthBorder.positive()
    : super(
        top: BorderSide(color: Colors.white, width: 5),
        left: BorderSide(color: Colors.white, width: 5),
        right: BorderSide(color: Colors.black, width: 5),
        bottom: BorderSide(color: Colors.black, width: 5),
      );

  DepthBorder.negative()
    : super(
        top: BorderSide(color: Colors.black, width: 5),
        left: BorderSide(color: Colors.black, width: 5),
        right: BorderSide(color: Colors.white, width: 5),
        bottom: BorderSide(color: Colors.white, width: 5),
      );
}
