import 'package:flutter/material.dart';
import 'package:plant_shop1/widget/custom_back_button.dart';
import 'package:plant_shop1/widget/search_field.dart';

class SearchResult extends StatelessWidget {
  const SearchResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: CustomBackButton(),
        title: Text('Search', style: TextStyle(color: Colors.black87)),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: EdgeInsets.only(top: 10, bottom: 20),
            child: SearchField(autofocus: true),
          ),
          _resultList(),
        ],
      ),
    );
  }

  Widget _resultList() {
    return Expanded(
      child: ListView.builder(
        itemBuilder: (_, __) => Container(),
        itemCount: 1,
      ),
    );
  }
}
