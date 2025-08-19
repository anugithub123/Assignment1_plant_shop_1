import 'package:flutter/material.dart';
import 'package:plant_shop1/constants/constants.dart';
import 'package:plant_shop1/models/plant_item.dart';
import 'package:plant_shop1/widget/plant_list_item.dart';

class PlantHorizontalList extends StatelessWidget {
  const PlantHorizontalList({super.key, required this.items});

  final List<PlantItem> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: plantListHeightBig,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: items.asMap().entries.map((item) {
          return PlantListItem(
            last: (item.key + 1) == items.length,
            plant: item.value,
          );
        }).toList(),
      ),
    );
  }
}
