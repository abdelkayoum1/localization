import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:localization/core/utile/constante_color.dart';

class TextStylee {
  static TextStyle appbarblack = TextStyle(
    fontFamily: 'Inter',
    fontSize: 32.sp,
    fontWeight: FontWeight.w600,
    color: ConstanteColor.black,
  );

  static TextStyle textlistblack = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.normal,
    color: ConstanteColor.black,
  );

  static TextStyle textbodyblack = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    color: ConstanteColor.black,
  );

  static TextStyle textbodygrey = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: ConstanteColor.grey,
  );
}
