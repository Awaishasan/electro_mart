import 'package:flutter/cupertino.dart';

extension  OnInt on int{
  SizedBox get horizontal=>SizedBox(width: toDouble(),);
  SizedBox get vertical => SizedBox(height: toDouble(),)
  ;
}