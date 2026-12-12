import 'package:material_ui/material_ui.dart';

typedef SelectableItemWidgetBuilder<T> = Widget Function(
  T item,
  int index,
  bool isSelected,
);

class SelectableListBuilder<T> extends StatefulWidget {
  final List<T> modelList;
  final SelectableItemWidgetBuilder<T> itemBuilder;
  final bool singleSelect;

  const SelectableListBuilder({
    super.key,
    required this.modelList,
    required this.itemBuilder,
    this.singleSelect = true,
  });

  @override
  State<StatefulWidget> createState() => _SelectableListBuilder<T>();
}

class _SelectableListBuilder<T> extends State<SelectableListBuilder<T>> {
  final List<int> _selectedItems = List<int>.empty();

  SelectableItemWidgetBuilder<T> get itemBuilder => widget.itemBuilder;

  List<T> get modelList => widget.modelList; //as List<T>;

  bool get singleSelect => widget.singleSelect;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: modelList.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          child: itemBuilder(
              modelList[index], index, _selectedItems.contains(index)),
          onTap: () {
            if (!_selectedItems.contains(index)) {
              setState(
                () {
                  if (singleSelect) _selectedItems.clear();
                  _selectedItems.add(index);
                },
              );
            }
          },
        );
      },
    );
  }
}
