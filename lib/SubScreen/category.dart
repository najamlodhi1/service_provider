import 'dart:async';
import 'package:flutter/material.dart';
import 'package:service_provider/views/mobile/swiggy/meat/meat_screen.dart';
import 'package:split_view/split_view.dart';
import 'package:service_provider/models/popular_category.dart';
import 'package:service_provider/utils/ui_helper.dart';

import 'package:service_provider/views/mobile/swiggy/groceries/grocery_screen.dart';
class MyApp extends StatefulWidget {

  @override
  _VerticalSplitViewState createState() => _VerticalSplitViewState();
}

class _VerticalSplitViewState extends State<MyApp> {
  final _dividerWidth = 5.0;

  //from 0-1
   double _ratio;
   double _maxWidth ;

  get _width1 => _ratio * _maxWidth;

  get _width2 => (1 - _ratio) * _maxWidth;

  @override
  void initState() {
    super.initState();
    _ratio = 0.8;
  }

  @override
  Widget build(BuildContext context) {
    final categories = PopularCategory.getPopularCategories();
    return LayoutBuilder(builder: (context, BoxConstraints constraints) {
      assert(_ratio <= 1);
      assert(_ratio >= 0);
      if (_maxWidth == null) _maxWidth = constraints.maxWidth - _dividerWidth;
      if (_maxWidth == constraints.maxWidth) {
        _maxWidth = constraints.maxWidth - _dividerWidth;
      }

      return SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Row(
          children: <Widget>[
            SizedBox(
              width: MediaQuery.of(context).size.width *0.25 -5,
              child: Container(
                color: Colors.white,

                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: categories.length,
                  itemBuilder: (context, index) => Container(
                      margin: const EdgeInsets.all(10.0),
                      width: 70.0,
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: <Widget>[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(5.0),
                            child: Container(
                              height: 80.0,
                              color: Colors.grey[200],
                            ),
                          ),
                          Positioned(
                            top: 20.0,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Image.asset(
                                  categories[index].image,
                                  height: 30.0,
                                  width: 40.0,
                                  fit: BoxFit.cover,
                                ),
                                UIHelper.verticalSpaceSmall(),
                                Text(
                                  "salon",
                                  style: TextStyle(fontSize: 10),
                                  textAlign: TextAlign.center,
                                )
                              ],
                            ),
                          ),
                        ],
                      )),
                ),
              )
          ,
              ),

            GestureDetector(
              behavior: HitTestBehavior.translucent,
              child: SizedBox(
                width: 2,
                height: constraints.maxHeight,
             child: Container(color: Colors.black,width: 2,),
              ),

            ),
            SizedBox(
              width: MediaQuery.of(context).size.width *0.75 -5,

              child: MeatScreen()
            ),
          ],
        ),
      );
    });
  }
}
