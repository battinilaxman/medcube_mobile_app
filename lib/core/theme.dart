import 'package:flutter/material.dart';

class ThemeConfig {
  // Light
  // RGB of #FFFFFF is rgb(20, 20, 22)
  static Map<int, Color> primaryLightSwatchColor = {
    50: Color.fromRGBO(255, 255, 255, .1),
    100: Color.fromRGBO(255, 255, 255, .2),
    200: Color.fromRGBO(255, 255, 255, .3),
    300: Color.fromRGBO(255, 255, 255, .4),
    400: Color.fromRGBO(255, 255, 255, .5),
    500: Color.fromRGBO(255, 255, 255, .6),
    600: Color.fromRGBO(255, 255, 255, .7),
    700: Color.fromRGBO(255, 255, 255, .8),
    800: Color.fromRGBO(255, 255, 255, .9),
    900: Color.fromRGBO(255, 255, 255, 1),
  };
  static MaterialColor primaryLightColor = MaterialColor(0xFFFFFFFF, primaryLightSwatchColor);
  static Map<int, Color> primaryAccentSwatchColor = {
    50: Color.fromRGBO(26, 217, 255, .1),
    100: Color.fromRGBO(26, 217, 255, .2),
    200: Color.fromRGBO(26, 217, 255, .3),
    300: Color.fromRGBO(26, 217, 255, .4),
    400: Color.fromRGBO(26, 217, 255, .5),
    500: Color.fromRGBO(26, 217, 255, .6),
    600: Color.fromRGBO(26, 217, 255, .7),
    700: Color.fromRGBO(26, 217, 255, .8),
    800: Color.fromRGBO(26, 217, 255, .9),
    900: Color.fromRGBO(26, 217, 255, 1),
  };
  static MaterialColor primaryAccentColor = MaterialColor(0xFFCCC72C, primaryLightSwatchColor);
  static Color appColor = Color(0xFF549BA6);
  static Color appColorLight = Color(0xFF0A4F73);
  static Color whiteColor = Color(0xFFFFFFFF);
  static Color blackColor = Color(0xFF000000);
  static Color redColor = Color(0xFFFF0000);  
  static Color appSecondaryColor = Color(0xFFCCC72C);
  static Color greyColor = Color(0xFF7E8A8C);
  static Color greenColorLight = Color(0xFF56CB4E);
  static Color whiteColorLight = Color(0xFFE8E5E5);
  static Color transparent = Colors.transparent;
  

  // Opacity Colors
  static Color grey10Color = Color(0xFF7E8A8C).withAlpha((0.1 * 255).toInt());
  static Color grey20Color = Color(0xFF7E8A8C).withAlpha((0.2 * 255).toInt());
  static Color grey50Color = Color(0xFF7E8A8C).withAlpha((0.5 * 255).toInt());
  static Color grey80Color = Color(0xFF7E8A8C).withAlpha((0.8 * 255).toInt());
  static Color black10Color = Color(0xff000000).withAlpha((0.1 * 255).toInt());
  static Color black20Color = Color(0xff000000).withAlpha((0.2 * 255).toInt());
  static Color black70Color = Color(0xff000000).withAlpha((0.7 * 255).toInt());
  static Color appColor10 = Color(0xFF0E783D).withAlpha((0.1 * 255).toInt());

  static Color appColor80 = Color(0xFF0E783D).withAlpha((0.8 * 255).toInt());
  
  
  
  
  
  //TextStyles
  //Primary Color TextStyles
  static TextStyle primary12light =  TextStyle(fontSize: 12,fontWeight: FontWeight.w400, color: ThemeConfig.appColor);
  static TextStyle primary12medium =  TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: ThemeConfig.appColor);
  static TextStyle primary12large =  TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: ThemeConfig.appColor);
  static TextStyle primary12bold =  TextStyle(fontSize: 12,fontWeight: FontWeight.w700,color: ThemeConfig.appColor);

  static TextStyle primary14light =  TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: ThemeConfig.appColor);
  static TextStyle primary14medium =  TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: ThemeConfig.appColor);
  static TextStyle primary14large =  TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: ThemeConfig.appColor);
  static TextStyle primary14bold =  TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: ThemeConfig.appColor);

  static TextStyle primary16light =  TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: ThemeConfig.appColor);
  static TextStyle primary16medium =  TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: ThemeConfig.appColor);
  static TextStyle primary16large =  TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: ThemeConfig.appColor);
  static TextStyle primary16bold =  TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: ThemeConfig.appColor);

  static TextStyle primary18light =  TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color: ThemeConfig.appColor);
  static TextStyle primary18medium =  TextStyle(fontSize: 18,fontWeight: FontWeight.w500,color: ThemeConfig.appColor);
  static TextStyle primary18large =  TextStyle(fontSize: 18,fontWeight: FontWeight.w600,color: ThemeConfig.appColor);
  static TextStyle primary18bold =  TextStyle(fontSize: 18,fontWeight: FontWeight.w700,color: ThemeConfig.appColor);

  static TextStyle primary20light =  TextStyle(fontSize: 20,fontWeight: FontWeight.w400,color: ThemeConfig.appColor);
  static TextStyle primary20medium =  TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: ThemeConfig.appColor);
  static TextStyle primary20large =  TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: ThemeConfig.appColor);
  static TextStyle primary20bold =  TextStyle(fontSize: 20,fontWeight: FontWeight.w700,color: ThemeConfig.appColor);
  
  static TextStyle primary22light =  TextStyle(fontSize: 22,fontWeight: FontWeight.w400,color: ThemeConfig.appColor);
  static TextStyle primary22medium =  TextStyle(fontSize: 22,fontWeight: FontWeight.w500,color: ThemeConfig.appColor);
  static TextStyle primary22large =  TextStyle(fontSize: 22,fontWeight: FontWeight.w600,color: ThemeConfig.appColor);
  static TextStyle primary22bold =  TextStyle(fontSize: 22,fontWeight: FontWeight.w700,color: ThemeConfig.appColor);

  static TextStyle primary24light =  TextStyle(fontWeight: FontWeight.w400,fontSize: 24,color: ThemeConfig.appColor);
  static TextStyle primary24medium =  TextStyle(fontWeight: FontWeight.w500,fontSize: 24,color: ThemeConfig.appColor);
  static TextStyle primary24large =  TextStyle(fontWeight: FontWeight.w600,fontSize: 24,color: ThemeConfig.appColor);
  static TextStyle primary24bold =  TextStyle(fontWeight: FontWeight.w700,fontSize: 24,color: ThemeConfig.appColor);

  static TextStyle primary26light =  TextStyle(fontWeight: FontWeight.w400,fontSize: 26,color: ThemeConfig.appColor);
  static TextStyle primary26medium =  TextStyle(fontWeight: FontWeight.w500,fontSize: 26,color: ThemeConfig.appColor);
  static TextStyle primary26large =  TextStyle(fontWeight: FontWeight.w600,fontSize: 26,color: ThemeConfig.appColor);
  static TextStyle primary26bold =  TextStyle(fontWeight: FontWeight.w700,fontSize: 26,color: ThemeConfig.appColor);

  static TextStyle primary28light =  TextStyle(fontWeight: FontWeight.w400,fontSize: 28,color: ThemeConfig.appColor);
  static TextStyle primary28medium =  TextStyle(fontWeight: FontWeight.w500,fontSize: 28,color: ThemeConfig.appColor);
  static TextStyle primary28large =  TextStyle(fontWeight: FontWeight.w600,fontSize: 28,color: ThemeConfig.appColor);
  static TextStyle primary28bold =  TextStyle(fontWeight: FontWeight.w700,fontSize: 28,color: ThemeConfig.appColor);

  static TextStyle primary30light =  TextStyle(fontWeight: FontWeight.w400,fontSize: 30,color: ThemeConfig.appColor);
  static TextStyle primary30medium =  TextStyle(fontWeight: FontWeight.w500,fontSize: 30,color: ThemeConfig.appColor);
  static TextStyle primary30large =  TextStyle(fontWeight: FontWeight.w600,fontSize: 30,color: ThemeConfig.appColor);
  static TextStyle primary30bold =  TextStyle(fontWeight: FontWeight.w700,fontSize: 30,color: ThemeConfig.appColor);

  //Secondary Colors TextStyles

  static TextStyle secondary12light =  TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: ThemeConfig.appColorLight);
  static TextStyle secondary12medium =  TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: ThemeConfig.appColorLight);
  static TextStyle secondary12large =  TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: ThemeConfig.appColorLight);
  static TextStyle secondary12bold =  TextStyle(fontSize: 12,fontWeight: FontWeight.w700,color: ThemeConfig.appColorLight);

  static TextStyle secondary14light =  TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: ThemeConfig.appColorLight);
  static TextStyle secondary14medium =  TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: ThemeConfig.appColorLight);
  static TextStyle secondary14large =  TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: ThemeConfig.appColorLight);
  static TextStyle secondary14bold =  TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: ThemeConfig.appColorLight );



  static TextStyle secondary20medium =  TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: ThemeConfig.appColorLight);
  static TextStyle secondary20large =  TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: ThemeConfig.appColorLight);
  static TextStyle secondary20bold =  TextStyle(fontSize: 20,fontWeight: FontWeight.w700,color: ThemeConfig.appColorLight);


  static TextStyle secondary30bold =  TextStyle(fontSize: 30,fontWeight: FontWeight.w600,color: ThemeConfig.appColorLight);

  //Black color textStyles
  
  static TextStyle black12light =  TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: ThemeConfig.blackColor);
  static TextStyle black12medium =  TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: ThemeConfig.blackColor);
  static TextStyle black12large =  TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: ThemeConfig.blackColor);
  static TextStyle black12bold =  TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: ThemeConfig.blackColor);

  static TextStyle black14light =  TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: ThemeConfig.blackColor);
  static TextStyle black14medium =  TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: ThemeConfig.blackColor);
  static TextStyle black14large =  TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: ThemeConfig.blackColor);
  static TextStyle black14bold =  TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: ThemeConfig.blackColor);

  static TextStyle black16light =  TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: ThemeConfig.blackColor);
  static TextStyle black16medium =  TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: ThemeConfig.blackColor);
  static TextStyle black16large =  TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: ThemeConfig.blackColor);
  static TextStyle black16bold =  TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: ThemeConfig.blackColor);

  static TextStyle black18light =  TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color: ThemeConfig.blackColor);
  static TextStyle black18medium =  TextStyle(fontSize: 18,fontWeight: FontWeight.w500,color: ThemeConfig.blackColor);
  static TextStyle black18large =  TextStyle(fontSize: 18,fontWeight: FontWeight.w600,color: ThemeConfig.blackColor);
  static TextStyle black18bold =  TextStyle(fontSize: 18,fontWeight: FontWeight.w700,color: ThemeConfig.blackColor);

  static TextStyle black20light =  TextStyle(fontSize: 20,fontWeight: FontWeight.w400,color: ThemeConfig.blackColor);
  static TextStyle black20medium =  TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: ThemeConfig.blackColor);
  static TextStyle black20large =  TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: ThemeConfig.blackColor);
  static TextStyle black20bold =  TextStyle(fontSize: 20,fontWeight: FontWeight.w700,color: ThemeConfig.blackColor);

  static TextStyle black24light =  TextStyle(fontSize: 24,fontWeight: FontWeight.w400,color: ThemeConfig.blackColor);
  static TextStyle black24medium =  TextStyle(fontSize: 24,fontWeight: FontWeight.w500,color: ThemeConfig.blackColor);
  static TextStyle black24large =  TextStyle(fontSize: 24,fontWeight: FontWeight.w600,color: ThemeConfig.blackColor);
  static TextStyle black24bold =  TextStyle(fontSize: 24,fontWeight: FontWeight.w700,color: ThemeConfig.blackColor);
  
  static TextStyle black44medium =  TextStyle(fontSize: 44,fontWeight: FontWeight.w500,color: ThemeConfig.blackColor);


  //White Color TextStyles
  static TextStyle white12light =  TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: ThemeConfig.whiteColor);
  static TextStyle white12medium =  TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: ThemeConfig.whiteColor);
  static TextStyle white12large =  TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: ThemeConfig.whiteColor);
  static TextStyle white12bold =  TextStyle(fontSize: 12,fontWeight: FontWeight.w700,color: ThemeConfig.whiteColor);

  static TextStyle white14light =  TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: ThemeConfig.whiteColor);
  static TextStyle white14medium =  TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: ThemeConfig.whiteColor);
  static TextStyle white14large =  TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: ThemeConfig.whiteColor);
  static TextStyle white14bold =  TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: ThemeConfig.whiteColor);

  static TextStyle white16light =  TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: ThemeConfig.whiteColor);
  static TextStyle white16medium =  TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: ThemeConfig.whiteColor);
  static TextStyle white16large =  TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: ThemeConfig.whiteColor);
  static TextStyle white16bold =  TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: ThemeConfig.whiteColor);
  static TextStyle white16bold16800 =  TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: ThemeConfig.whiteColor);

  static TextStyle white18light =  TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color: ThemeConfig.whiteColor);
  static TextStyle white18medium =  TextStyle(fontSize: 18,fontWeight: FontWeight.w500,color: ThemeConfig.whiteColor);
  static TextStyle white18large =  TextStyle(fontSize: 18,fontWeight: FontWeight.w600,color: ThemeConfig.whiteColor);
  static TextStyle white18bold =  TextStyle(fontSize: 18,fontWeight: FontWeight.w700,color: ThemeConfig.whiteColor);

  static TextStyle white20light =  TextStyle(fontSize: 20,fontWeight: FontWeight.w400,color: ThemeConfig.whiteColor);
  static TextStyle white20medium =  TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: ThemeConfig.whiteColor);
  static TextStyle white20large =  TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: ThemeConfig.whiteColor);
  static TextStyle white20bold =  TextStyle(fontSize: 20,fontWeight: FontWeight.w700,color: ThemeConfig.whiteColor);

  static TextStyle white24light =  TextStyle(fontSize: 24,fontWeight: FontWeight.w400,color: ThemeConfig.whiteColor);
  static TextStyle white24medium =  TextStyle(fontSize: 24,fontWeight: FontWeight.w500,color: ThemeConfig.whiteColor);
  static TextStyle white24large =  TextStyle(fontSize: 24,fontWeight: FontWeight.w600,color: ThemeConfig.whiteColor);
  static TextStyle white24bold =  TextStyle(fontSize: 24,fontWeight: FontWeight.w700,color: ThemeConfig.whiteColor);
  
  
  //grey color TextStyles

  static TextStyle grey12light =  TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: ThemeConfig.greyColor);
  static TextStyle grey12medium =  TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: ThemeConfig.greyColor);
  static TextStyle grey12large =  TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: ThemeConfig.greyColor);
  static TextStyle grey12bold =  TextStyle(fontSize: 12,fontWeight: FontWeight.w700,color: ThemeConfig.greyColor);
  
  static TextStyle grey14light =  TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: ThemeConfig.greyColor);
  static TextStyle grey14medium =  TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: ThemeConfig.greyColor);
  static TextStyle grey14large =  TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: ThemeConfig.greyColor);
  static TextStyle grey14bold =  TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: ThemeConfig.greyColor);

  static TextStyle grey16light =  TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: ThemeConfig.greyColor);
  static TextStyle grey16medium =  TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: ThemeConfig.greyColor);
  static TextStyle grey16large =  TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: ThemeConfig.greyColor);
  static TextStyle grey16bold =  TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: ThemeConfig.greyColor);

  static TextStyle grey18light =  TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color: ThemeConfig.greyColor);
  static TextStyle grey18medium =  TextStyle(fontSize: 18,fontWeight: FontWeight.w500,color: ThemeConfig.greyColor);
  static TextStyle grey18large =  TextStyle(fontSize: 18,fontWeight: FontWeight.w600,color: ThemeConfig.greyColor);
  static TextStyle grey18bold =  TextStyle(fontSize: 18,fontWeight: FontWeight.w700,color: ThemeConfig.greyColor);

    static TextStyle grey30bold =  TextStyle(fontSize: 30,fontWeight: FontWeight.w700,color: ThemeConfig.greyColor);


  static TextStyle lightgrey =  TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: Color(0xFF585858));
  static TextStyle lightblue =  TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: Color(0xFF192838));



  //orange color TextStyles
  static TextStyle orange12light =  TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xFFE67E22));
  static TextStyle orange12medium =  TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Color(0xFFE67E22));
  //appcolor textstyles
  static TextStyle appcolor12light =  TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: ThemeConfig.appColor);



  // profile page pink color 
    static TextStyle pinksmall=  TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xFFE54F6D));
  static TextStyle pinklight14500 =  TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Color(0xFFE54F6D));
  static TextStyle pinklight14600 =  TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: Color(0xFFE54F6D));
  static TextStyle pinklight16600 =  TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: Color(0xFFE54F6D));

  //gold color
  static TextStyle lightorange =  TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: Color(0xFFF8C631));

  //profile page green color
  static TextStyle smallgreen =  TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xFF14BF81));



  static TextStyle lightgreen14500 =  TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Color(0xFF14BF81));
  static TextStyle lightgreen14600 =  TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: Color(0xFF14BF81));

  //green text
  static TextStyle lightgree16600 =  TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: Color(0xFF4DC591));

  //green text
  static TextStyle green14500 =  TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Color(0xFF2A8F4C));

}
