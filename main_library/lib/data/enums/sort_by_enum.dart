class SortByEnum {
  static const defaultSort = "Default";
  static const id = "Id";
  static const name = "Name";
  static const title = "title";
  static const date = "Date";
  static const random = "Random";
}

// enum SortByEnum {
//   DEFAULT,
//   ID,
//   NAME,
//   DATE,
//   RANDOM,
// }

// extension OrderByExtension on SortByEnum {
//   String get name {
//     switch (this) {
//       case SortByEnum.DEFAULT:
//         return 'Default';
//       case SortByEnum.ID:
//         return 'Id';
//       case SortByEnum.NAME:
//         return 'Name';
//       case SortByEnum.DATE:
//         return 'Date';
//       case SortByEnum.RANDOM:
//         return 'Random';
//       default:
//         return "";
//     }
//   }
// }
