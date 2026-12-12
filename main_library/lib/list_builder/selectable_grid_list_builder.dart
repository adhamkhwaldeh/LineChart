import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

// typedef SelectableItemWidgetBuilder<T> = ;

class SelectableGridListBuilder<T> extends HookWidget {
  final List<T> modelList;
  final Widget Function(T item, int index, bool isSelected) itemBuilder;
  final Function(T item, int index) onItemSelect;
  final bool singleSelect;

  const SelectableGridListBuilder({
    super.key,
    required this.modelList,
    required this.itemBuilder,
    required this.onItemSelect,
    this.singleSelect = true,
  });

  @override
  Widget build(BuildContext context) {
    var selectedItems = useState(List<int>.empty(growable: true));
    return GridView.count(
      shrinkWrap: true,
      primary: true,
      crossAxisCount: 2,
      childAspectRatio: 2.7,
      crossAxisSpacing: 18.0,
      mainAxisSpacing: 2.0,
      children: List.generate(
        modelList.length,
        (index) {
          return GestureDetector(
            child: itemBuilder(
              modelList[index],
              index,
              selectedItems.value.contains(index),
            ),
            onTap: () {
              if (!selectedItems.value.contains(index)) {
                if (singleSelect) selectedItems.value.clear();
                var tmp = List.of(selectedItems.value, growable: true);
                tmp.add(index);
                selectedItems.value = tmp;
                onItemSelect(modelList[index], index);
              }
            },
          );
        },
      ),
    );
  }
}
