// import 'package:flutter/cupertino.dart';

// import 'dart:math';

// /// SizeConfigWidget is used directly under MaterialApp
// /// you have to provide draft size and child in this and provide UniqueKey() always.
// class SizeConfigWidget extends StatefulWidget {
//   const SizeConfigWidget(
//       {super.key, required this.child, required this.draftSize});

//   final Widget child;
//   final Size draftSize;

//   @override
//   State<SizeConfigWidget> createState() => _SizeConfigWidgetState();
// }

// class _SizeConfigWidgetState extends State<SizeConfigWidget> {
//   @override
//   void didChangeDependencies() {
//     debugPrint('Dependency changed!');
//     super.didChangeDependencies();
//   }

//   @override
//   void didUpdateWidget(covariant SizeConfigWidget oldWidget) {
//     debugPrint('Dependency changed!');
//     super.didUpdateWidget(oldWidget);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         SizeConfig.initialize(
//           context: context,
//           draftWidth: widget.draftSize.width,
//           draftHeight: widget.draftSize.height,
//         );
//         return widget.child;
//       },
//     );
//   }
// }

// /// SizeConfig class is used to calculate h, w, sp & r.
// /// To use this you have 2 option:
// /// 1. User SizeConfigWidget
// /// 2. or you can initialize SizeConfig.initialize once after MaterialApp
// /// it uses Singleton feature
// class SizeConfig {
//   SizeConfig(
//       {required double widthScale,
//       required double heightScale,
//       bool minTextAdapt = false})
//       : _widthScale = widthScale,
//         _heightScale = heightScale,
//         _textScale = minTextAdapt ? min(widthScale, heightScale) : widthScale;

//   factory SizeConfig.initialize({
//     required BuildContext context,
//     required double draftWidth,
//     required double draftHeight,
//     bool minTextAdapt = false,
//   }) {
//     final double actualWidth = MediaQuery.of(context).size.width;
//     final double widthScale = actualWidth / draftWidth;

//     //height scale calculate
//     final double actualHeight = MediaQuery.of(context).size.height;
//     final double heightScale = actualHeight / draftHeight;

//     instance = SizeConfig(
//         heightScale: heightScale,
//         widthScale: widthScale,
//         minTextAdapt: minTextAdapt);

//     if (instance != null) {
//       return instance!;
//     } else {
//       return instance!;
//     }
//   }

//   late final double _widthScale;
//   late final double _heightScale;
//   late final double _textScale;

//   double getHeight(num height) => height * _heightScale;

//   double getWidth(num width) => width * _widthScale;

//   double getTextSize(num textSize) => textSize * _textScale;

//   double getRadius(num r) => r * min(_widthScale, _heightScale);

//   static SizeConfig? instance;
// }

// extension SizeConfigExtension on num {
//   double get h => SizeConfig.instance!.getHeight(this);

//   double get w => SizeConfig.instance!.getWidth(this);

//   double get sp => SizeConfig.instance!.getTextSize(this);

//   double get r => SizeConfig.instance!.getRadius(this);
// }

// /// Get Spaces between layouts
// /// Example : 12.sw is equal below code
// ///  SizedBox(
// ///     width: 12,
// ///   )
// extension Spaces on num {
//   SizedBox get sh => SizedBox(
//         /// SizedBox/Space with Height
//         height: toDouble(),
//       );

//   SizedBox get sw => SizedBox(
//         /// SizedBox/Space with width
//         width: toDouble(),
//       );

//   SizedBox get shw => SizedBox(
//         /// SizedBox/Space with height and width
//         width: toDouble(),
//         height: toDouble(),
//       );
// }

// extension EdgeInsetsGetter on num {
//   EdgeInsets get edgeHor => EdgeInsets.symmetric(horizontal: toDouble());

//   EdgeInsets get edgeVer => EdgeInsets.symmetric(vertical: toDouble());

//   EdgeInsets get edgeVerHor =>
//       EdgeInsets.symmetric(vertical: toDouble(), horizontal: toDouble());
// }

// extension PaddingOrMargin on Widget {
//   Padding pHor(num value) => Padding(
//         /// Padding horizontally
//         padding: value.edgeHor,
//         child: this,
//       );

//   Padding pVer(num value) => Padding(
//         /// Padding with vertically
//         padding: value.edgeVer,
//         child: this,
//       );

//   Padding pHorVer(num value) => Padding(
//         /// Padding with horizontally and vertically
//         padding: value.edgeVerHor,
//         child: this,
//       );

//   Container mHor(num value) => Container(
//         /// Margin horizontally
//         margin: value.edgeHor,
//         child: this,
//       );

//   Container mVer(num value) => Container(
//         /// Margin vertically
//         margin: value.edgeVer,
//         child: this,
//       );

//   Container mHorVer(num value) => Container(
//         /// Margin horizontally and vertically
//         margin: value.edgeVerHor,
//         child: this,
//       );
// }

// /// Full width and height of screen from context
// /// Example : 'context.width' to get screen width
// extension SizeExtension on BuildContext {
//   double get width => MediaQuery.of(this).size.width;

//   double get height => MediaQuery.of(this).size.height;
// }
