// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// // import 'package:main_library/settings/custom_settings_tile.dart';
// import 'package:settings_ui/src/utils/settings_theme.dart';

// // import 'colors.dart';

// class CustomeCupertinoSettingsSection extends StatelessWidget {
//   const CustomeCupertinoSettingsSection(
//     this.items, {
//     Key? key,
//     this.header,
//     this.footer,
//   }) : super(key: key) //: assert(items != null)
//   ;

//   final List<Widget> items;

//   final Widget? header;
//   final Widget? footer;

//   @override
//   Widget build(BuildContext context) {
//     final List<Widget> columnChildren = [];
//     if (header != null) {
//       columnChildren.add(DefaultTextStyle(
//         style: const TextStyle(
//           color: CupertinoColors.inactiveGray,
//           fontSize: 13.5,
//           letterSpacing: -0.5,
//         ),
//         child: Padding(
//           padding: const EdgeInsets.only(
//             left: 15.0,
//             right: 15.0,
//             bottom: 6.0,
//           ),
//           child: header,
//         ),
//       ));
//     }

//     List<Widget> itemsWithDividers = [];
//     for (int i = 0; i < items.length; i++) {
//       final leftPadding =
//           (items[i] as CustomSettingsTile).leading == null ? 15.0 : 54.0;
//       if (i < items.length - 1) {
//         itemsWithDividers.add(items[i]);
//         itemsWithDividers.add(Divider(
//           height: 0.3,
//           indent: leftPadding,
//         ));
//       } else {
//         itemsWithDividers.add(items[i]);
//       }
//     }

//     columnChildren.add(
//       Container(
//         decoration: BoxDecoration(
//           color: Theme.of(context).brightness == Brightness.light
//               ? CupertinoColors.white
//               : iosTileDarkColor,
//           border: const Border(
//             top: BorderSide(
//               color: borderColor,
//               width: 0.3,
//             ),
//             bottom: BorderSide(
//               color: borderColor,
//               width: 0.3,
//             ),
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: itemsWithDividers,
//         ),
//       ),
//     );

//     if (footer != null) {
//       columnChildren.add(DefaultTextStyle(
//         style: const TextStyle(
//           color: groupSubtitle,
//           fontSize: 13.0,
//           letterSpacing: -0.08,
//         ),
//         child: Padding(
//           padding: const EdgeInsets.only(
//             left: 15.0,
//             right: 15.0,
//             top: 7.5,
//           ),
//           child: footer,
//         ),
//       ));
//     }

//     return Padding(
//       padding: EdgeInsets.only(
//         top: header == null ? 35.0 : 22.0,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: columnChildren,
//       ),
//     );
//   }
// }
