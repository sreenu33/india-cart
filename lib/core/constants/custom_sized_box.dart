import 'package:flutter/material.dart';

class CustomSizedBox {
  // Vertical Spacing
  static const SizedBox vSmall = SizedBox(height: 4);
  static const SizedBox vExtraSmall = SizedBox(height: 8);
  static const SizedBox vMedium = SizedBox(height: 12);
  static const SizedBox vLarge = SizedBox(height: 16);
  static const SizedBox vExtraLarge = SizedBox(height: 20);
  static const SizedBox vHuge = SizedBox(height: 24);
  static const SizedBox vExtraHuge = SizedBox(height: 32);
  static const SizedBox vGiant = SizedBox(height: 40);
  static const SizedBox vExtraGiant = SizedBox(height: 48);
  static const SizedBox vMassive = SizedBox(height: 64);

  // Horizontal Spacing
  static const SizedBox hSmall = SizedBox(width: 4);
  static const SizedBox hExtraSmall = SizedBox(width: 8);
  static const SizedBox hMedium = SizedBox(width: 12);
  static const SizedBox hLarge = SizedBox(width: 16);
  static const SizedBox hExtraLarge = SizedBox(width: 20);
  static const SizedBox hHuge = SizedBox(width: 24);
  static const SizedBox hExtraHuge = SizedBox(width: 32);
  static const SizedBox hGiant = SizedBox(width: 40);
  static const SizedBox hExtraGiant = SizedBox(width: 48);
  static const SizedBox hMassive = SizedBox(width: 64);

  // Padding Values
  static const EdgeInsets paddingSmall = EdgeInsets.all(4);
  static const EdgeInsets paddingExtraSmall = EdgeInsets.all(8);
  static const EdgeInsets paddingMedium = EdgeInsets.all(12);
  static const EdgeInsets paddingLarge = EdgeInsets.all(16);
  static const EdgeInsets paddingExtraLarge = EdgeInsets.all(20);
  static const EdgeInsets paddingHuge = EdgeInsets.all(24);
  static const EdgeInsets paddingExtraHuge = EdgeInsets.all(32);
  static const EdgeInsets paddingGiant = EdgeInsets.all(40);

  // Symmetric Padding
  static const EdgeInsets paddingVerticalSmall = EdgeInsets.symmetric(vertical: 4);
  static const EdgeInsets paddingVerticalExtraSmall = EdgeInsets.symmetric(vertical: 8);
  static const EdgeInsets paddingVerticalMedium = EdgeInsets.symmetric(vertical: 12);
  static const EdgeInsets paddingVerticalLarge = EdgeInsets.symmetric(vertical: 16);
  static const EdgeInsets paddingVerticalExtraLarge = EdgeInsets.symmetric(vertical: 20);
  static const EdgeInsets paddingVerticalHuge = EdgeInsets.symmetric(vertical: 24);
  static const EdgeInsets paddingHorizontalSmall = EdgeInsets.symmetric(horizontal: 4);
  static const EdgeInsets paddingHorizontalExtraSmall = EdgeInsets.symmetric(horizontal: 8);
  static const EdgeInsets paddingHorizontalMedium = EdgeInsets.symmetric(horizontal: 12);
  static const EdgeInsets paddingHorizontalLarge = EdgeInsets.symmetric(horizontal: 16);
  static const EdgeInsets paddingHorizontalExtraLarge = EdgeInsets.symmetric(horizontal: 20);
  static const EdgeInsets paddingHorizontalHuge = EdgeInsets.symmetric(horizontal: 24);

  // Margins
  static const EdgeInsets marginSmall = EdgeInsets.all(4);
  static const EdgeInsets marginExtraSmall = EdgeInsets.all(8);
  static const EdgeInsets marginMedium = EdgeInsets.all(12);
  static const EdgeInsets marginLarge = EdgeInsets.all(16);
  static const EdgeInsets marginExtraLarge = EdgeInsets.all(20);
  static const EdgeInsets marginHuge = EdgeInsets.all(24);
  static const EdgeInsets marginExtraHuge = EdgeInsets.all(32);
  static const EdgeInsets marginGiant = EdgeInsets.all(40);

  // Symmetric Margins
  static const EdgeInsets marginVerticalSmall = EdgeInsets.symmetric(vertical: 4);
  static const EdgeInsets marginVerticalExtraSmall = EdgeInsets.symmetric(vertical: 8);
  static const EdgeInsets marginVerticalMedium = EdgeInsets.symmetric(vertical: 12);
  static const EdgeInsets marginVerticalLarge = EdgeInsets.symmetric(vertical: 16);
  static const EdgeInsets marginVerticalExtraLarge = EdgeInsets.symmetric(vertical: 20);
  static const EdgeInsets marginVerticalHuge = EdgeInsets.symmetric(vertical: 24);
  static const EdgeInsets marginHorizontalSmall = EdgeInsets.symmetric(horizontal: 4);
  static const EdgeInsets marginHorizontalExtraSmall = EdgeInsets.symmetric(horizontal: 8);
  static const EdgeInsets marginHorizontalMedium = EdgeInsets.symmetric(horizontal: 12);
  static const EdgeInsets marginHorizontalLarge = EdgeInsets.symmetric(horizontal: 16);
  static const EdgeInsets marginHorizontalExtraLarge = EdgeInsets.symmetric(horizontal: 20);
  static const EdgeInsets marginHorizontalHuge = EdgeInsets.symmetric(horizontal: 24);

  // Card Padding
  static const EdgeInsets cardPadding = EdgeInsets.all(16);
  static const EdgeInsets cardPaddingLarge = EdgeInsets.all(20);
  static const EdgeInsets cardPaddingHuge = EdgeInsets.all(24);

  // List Item Padding
  static const EdgeInsets listItemPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
  static const EdgeInsets listItemPaddingLarge = EdgeInsets.symmetric(horizontal: 16, vertical: 12);

  // Form Padding
  static const EdgeInsets formPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
  static const EdgeInsets formPaddingLarge = EdgeInsets.symmetric(horizontal: 16, vertical: 12);

  // Button Spacing
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
  static const EdgeInsets buttonPaddingLarge = EdgeInsets.symmetric(horizontal: 20, vertical: 12);

  // AppBar Padding
  static const EdgeInsets appBarPadding = EdgeInsets.symmetric(horizontal: 16);
  static const EdgeInsets appBarPaddingLarge = EdgeInsets.symmetric(horizontal: 20);

  // Container Padding
  static const EdgeInsets containerPadding = EdgeInsets.all(16);
  static const EdgeInsets containerPaddingLarge = EdgeInsets.all(20);
  static const EdgeInsets containerPaddingHuge = EdgeInsets.all(24);

  // Dialog Padding
  static const EdgeInsets dialogPadding = EdgeInsets.symmetric(horizontal: 24, vertical: 16);
  static const EdgeInsets dialogPaddingLarge = EdgeInsets.symmetric(horizontal: 24, vertical: 20);

  // SnackBar Padding
  static const EdgeInsets snackBarPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 12);

  // Bottom Navigation Padding
  static const EdgeInsets bottomNavPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
  static const EdgeInsets bottomNavPaddingLarge = EdgeInsets.symmetric(horizontal: 20, vertical: 12);

  // Floating Action Button Margin
  static const EdgeInsets fabMargin = EdgeInsets.only(right: 16, bottom: 16);
  static const EdgeInsets fabMarginLarge = EdgeInsets.only(right: 20, bottom: 20);

  // Custom Spacing Methods
  static SizedBox vertical(double height) => SizedBox(height: height);
  static SizedBox horizontal(double width) => SizedBox(width: width);
  
  static EdgeInsets padding(double value) => EdgeInsets.all(value);
  static EdgeInsets paddingSymmetric({double? vertical, double? horizontal}) => 
    EdgeInsets.symmetric(vertical: vertical ?? 0, horizontal: horizontal ?? 0);
  
  static EdgeInsets margin(double value) => EdgeInsets.all(value);
  static EdgeInsets marginSymmetric({double? vertical, double? horizontal}) => 
    EdgeInsets.symmetric(vertical: vertical ?? 0, horizontal: horizontal ?? 0);
}