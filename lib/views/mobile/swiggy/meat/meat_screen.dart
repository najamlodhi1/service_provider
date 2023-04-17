import 'package:card_swiper/card_swiper.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:service_provider/models/spotlight_best_top_food.dart';
import 'package:service_provider/utils/app_colors.dart';
import 'package:service_provider/utils/ui_helper.dart';
import 'package:service_provider/widgets/custom_divider_view.dart';
import 'package:faq/faq.dart';
import 'package:service_provider/widgets/reviewUI.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:smooth_star_rating/smooth_star_rating.dart';
import 'package:coupon_uikit/coupon_uikit.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:infinite_listview/infinite_listview.dart';
import 'package:booking_calendar/booking_calendar.dart';

import '../../../../models/restaurant_detail.dart';
import 'package:service_provider/constant.dart';

ScrollController listScrollController = ScrollController();
List<String> childCategoryImageList = [];

class MeatScreen extends StatefulWidget {
  const MeatScreen({Key key}) : super(key: key);

  @override
  State<MeatScreen> createState() => _MeatScreenState();
}

class _MeatScreenState extends State<MeatScreen> {
  @override
  void initState() {
    super.initState();
    _fetchbannerImageList123();
  }

  void _fetchbannerImageList123() async {
    await FirebaseFirestore.instance.collection('child_category').get().then(
        (value) {
      setState(() {
        childCategoryImageList = List.generate(value.size, (index) {
          return value.docs[index].data()['image'].toString();
        });
      });
      // all.add(images);
    }, onError: (err) {
      print(err);
    });
  }

  @override
  Widget build(BuildContext context) {
    print("childCategoryImageList${childCategoryImageList.length}");
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _SearchView(),
                    _MeatOfferBannerView(),
                    /* _StoresListView(
                      title: 'Nearby stores',
                      desc: 'Trusted for best buying experience',
                    ),*/
                    const CustomDividerView(dividerHeight: 10.0),
                    _FoodListView(
                      title: 'Bathroom Cleaning',
                      foods: RestaurantDetail.getBreakfast(),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Container _buildAppBar(BuildContext context) => Container(
        height: 80.0,
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context)),
            UIHelper.horizontalSpaceSmall(),
            Container(
              height: 32.0,
              width: 32.0,
              decoration: BoxDecoration(
                border: Border.all(width: 1.0),
                borderRadius: BorderRadius.circular(16.2),
              ),
              child: const Icon(
                Icons.location_on,
                color: Colors.orange,
                size: 25.0,
              ),
            ),
            UIHelper.horizontalSpaceSmall(),
            Text(
              'Salon',
              style: Theme.of(context).textTheme.headline6,
            )
          ],
        ),
      );
}

class _SearchView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        const CustomDividerView(dividerHeight: 3.0),
        Container(
          padding: const EdgeInsets.only(left: 15.0, top: 2.0, bottom: 2.0),
          margin: const EdgeInsets.symmetric(horizontal: 15.0),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[400]),
            borderRadius: BorderRadius.circular(2.0),
            color: Colors.white,
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.grey[200],
                blurRadius: 3.0,
                spreadRadius: 5.0,
              )
            ],
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: Theme.of(context).textTheme.subtitle2.copyWith(
                          color: Colors.grey,
                          fontSize: 17.0,
                          fontWeight: FontWeight.w600,
                        ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              UIHelper.horizontalSpaceMedium(),
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {},
              )
            ],
          ),
        ),
      ],
    );
  }
}

class _MeatOfferBannerView extends StatelessWidget {
  // final List<String> images = [
  //   'assets/banner1.jpeg',
  //   'assets/banner2.jpeg',
  //   'assets/banner1.jpeg',
  //   'assets/banner2.jpeg',
  // ];
  String DocID;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15.0),
      height: 150.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection("child_category")
              .where('subCategoryId', isEqualTo: DocID)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Text('Something went wrong');
            } else if (snapshot.hasData || snapshot.data != null) {
              return   Swiper(
                itemHeight: 150,
                duration: 500,
                itemWidth: double.infinity,
                pagination: const SwiperPagination(),
                itemCount: childCategoryImageList.length,
                itemBuilder: (BuildContext context, int index) => Image.network(
                  childCategoryImageList[index],
                  fit: BoxFit.fill,
                ),
                autoplay: true,
                viewportFraction: 1.0,
                scale: 0.9,
              );
            }
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.black,
                ),
              ),
            );
          }),

    );
  }
}

class _CardView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15.0),
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: Colors.orange[100],
        border: Border.all(color: swiggyOrange, width: 2.0),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Row(
        children: <Widget>[
          Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'No-contact Delivery',
                        style: Theme.of(context).textTheme.headline6,
                      ),
                      UIHelper.verticalSpaceExtraSmall(),
                      Text(
                        'Have your order dropped of at your door or gate for added safety',
                        style: Theme.of(context).textTheme.bodyText1,
                      ),
                    ],
                  ),
                ),
                UIHelper.verticalSpaceExtraSmall(),
                TextButton(
                  child: Text(
                    'Know More',
                    style: Theme.of(context)
                        .textTheme
                        .headline6
                        .copyWith(color: darkOrange),
                  ),
                  onPressed: () {},
                )
              ],
            ),
          ),
          UIHelper.horizontalSpaceSmall(),
          ClipOval(
            child: Image.asset(
              'assets/images/food3.jpg',
              height: 90.0,
              width: 90.0,
            ),
          )
        ],
      ),
    );
  }
}

class _StoresListView extends StatelessWidget {
  final String title;
  final String desc;

  final foods = SpotlightBestTopFood.getPopularAllRestaurants();

  _StoresListView({
    Key key,
    this.title,
    this.desc,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Bathroom and Kitchen Cleaning',
                  style: Theme.of(context)
                      .textTheme
                      .subtitle2
                      .copyWith(fontWeight: FontWeight.bold, fontSize: 16.0),
                ),
                UIHelper.verticalSpaceSmall(),
                const CustomDividerView(dividerHeight: 1.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildVerticalStack(context, '4.1', 'Packaging 80%'),
                    _buildVerticalStack(context, '29 mins', 'Delivery Time'),
                    _buildVerticalStack(context, 'Rs150', 'For Two'),
                  ],
                ),
                const CustomDividerView(dividerHeight: 1.0),
                UIHelper.verticalSpaceMedium(),
                Column(
                  children: <Widget>[
                    _buildOfferTile(
                        context, '30% off up to Rs75 | Use code TRYNEW'),
                    _buildOfferTile(context,
                        '20% off up to Rs100 with SBI credit cards, once per week | Use code 100SBI')
                  ],
                ),
                UIHelper.verticalSpaceSmall(),
              ],
            ),
          ),
          const CustomDividerView(dividerHeight: 10.0),
          _FoodListView(
            title: 'Bathroom Cleaning',
            foods: RestaurantDetail.getBreakfast(),
          ),
        ],
      ),
    );
  }

  Padding _buildOfferTile(BuildContext context, String desc) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: Row(
          children: <Widget>[
            Icon(Icons.local_offer, color: Color(0xFF1971C2), size: 15.0),
            UIHelper.horizontalSpaceSmall(),
            Flexible(
              child: Text(
                desc,
                style: Theme.of(context)
                    .textTheme
                    .bodyText1
                    .copyWith(fontSize: 13.0),
              ),
            )
          ],
        ),
      );

  Expanded _buildVerticalStack(
          BuildContext context, String title, String subtitle) =>
      Expanded(
        child: SizedBox(
          height: 60.0,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .subtitle2
                    .copyWith(fontSize: 15.0),
              ),
              UIHelper.verticalSpaceExtraSmall(),
              Text(subtitle,
                  style: Theme.of(context)
                      .textTheme
                      .bodyText1
                      .copyWith(fontSize: 13.0))
            ],
          ),
        ),
      );
}

class _ListViewHeader extends StatelessWidget {
  final String title;
  final String desc;

  const _ListViewHeader({
    Key key,
    this.title,
    this.desc,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(
              Icons.check_circle_outline,
              color: Colors.blue[300],
            ),
            UIHelper.horizontalSpaceSmall(),
            Text(
              title,
              style: Theme.of(context).textTheme.subtitle2.copyWith(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        UIHelper.verticalSpaceExtraSmall(),
        Text(desc)
      ],
    );
  }
}

class _RecommendedFoodView extends StatelessWidget {
  final foods = RestaurantDetail.getBreakfast();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      child: GridView.count(
        shrinkWrap: true,
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(
          foods.length,
          (index) => Container(
            margin: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(
                  child: Image.asset(
                    foods[index].image,
                    fit: BoxFit.fill,
                  ),
                ),
                UIHelper.verticalSpaceExtraSmall(),
                SizedBox(
                  height: 80.0,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'BREAKFAST',
                        style: Theme.of(context).textTheme.bodyText1.copyWith(
                              fontSize: 10.0,
                              color: Colors.grey[700],
                            ),
                      ),
                      UIHelper.verticalSpaceExtraSmall(),
                      Row(
                        children: <Widget>[
                          UIHelper.horizontalSpaceExtraSmall(),
                          Flexible(
                            child: Text(
                              foods[index].title,
                              maxLines: 1,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceMedium(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(foods[index].price,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyText1
                                  .copyWith(fontSize: 10.0)),
                          const AddBtnView()
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*class AddBtnView extends StatelessWidget {
  const AddBtnView({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 25.0),

      child:Stack(
          clipBehavior: Clip.none,

        children: <Widget>[
          SizedBox(height:20),
          Container(
            height: 100,
            width: 100,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child:
              Image.asset(
                "assets/banner1.jpeg",
                fit: BoxFit.cover,
              ),
            ),
          ),
Positioned(
  child:FloatingActionButton.extended(
        label: Text("ADD",style: TextStyle(fontSize: 12,color:Color(0xFF1971C2) ),),
        onPressed: () {
          print('ADD');
        },
        backgroundColor: Colors.white,
      )
         ,  right: 8,
  left: 8,
  bottom: -20,
)

        ],


      ),
    );
  }
}*/
class AddBtnView extends StatelessWidget {
  const AddBtnView({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 25.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
      ),
      child: Text(
        'ADD',
        style: Theme.of(context)
            .textTheme
            .subtitle2
            .copyWith(color: Color(0xFF1971C2)),
      ),
    );
  }
}

class _FoodListView extends StatelessWidget {
  const _FoodListView({
    Key key,
    this.title,
    this.foods,
  }) : super(key: key);

  final String title;
  final List<RestaurantDetail> foods;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          UIHelper.verticalSpaceMedium(),
          Text(
            title,
            style:
                Theme.of(context).textTheme.subtitle2.copyWith(fontSize: 18.0),
          ),
          UIHelper.verticalSpaceMedium(),
          ListView.builder(
              shrinkWrap: true,
              itemCount: foods.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => Column(children: [
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(),
                          borderRadius: BorderRadius.all(Radius.circular(20))),
                      child: Column(
                        children: <Widget>[
                          SizedBox(height: 10),
                          Container(
                            margin: EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
                            child: Image.asset(
                              "assets/banner1.jpeg",
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Padding(
                              padding:
                                  EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: <Widget>[
                                        Text("Intense bathroom cleaning",
                                            maxLines: 2,
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15)),
                                        Row(children: [
                                          Icon(
                                            Icons.star,
                                            color: Colors.black,
                                            size: 15.0,
                                            semanticLabel:
                                                'Text to announce in accessibility modes',
                                          ),
                                          Text("4.7 (541.8K)",
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  color: Colors.black)),
                                        ])
                                      ],
                                    ),
                                  ),
                                  Column(children: <Widget>[
                                    GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    Details()),
                                          );
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6.0, horizontal: 25.0),
                                          decoration: BoxDecoration(
                                            border:
                                                Border.all(color: Colors.grey),
                                          ),
                                          child: Text(
                                            'ADD',
                                            style: Theme.of(context)
                                                .textTheme
                                                .subtitle2
                                                .copyWith(
                                                    color: Color(0xFF1971C2)),
                                          ),
                                        )),
                                    SizedBox(height: 5),
                                    Text("6 Option Available",
                                        style: TextStyle(
                                            fontSize: 10, color: Colors.black)),
                                  ])
                                ],
                              )),
                          SizedBox(
                            height: 20,
                          ),
                          Padding(
                              padding:
                                  EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
                              child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Expanded(
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [
                                          Text(
                                              "Abhyangam Full Body + Free Foot Massage",
                                              maxLines: 2,
                                              style: TextStyle(fontSize: 12)),
                                          SizedBox(
                                            height: 6,
                                          ),
                                          GestureDetector(
                                            child: Text("View Details",
                                                style: TextStyle(
                                                    fontSize: 15,
                                                    color: Color(0xFF1971C2),
                                                    fontWeight:
                                                        FontWeight.bold)),
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        Details()),
                                              );
                                            },
                                          ),
                                        ])),
                                    Text("Start at ₹123",
                                        style: TextStyle(
                                            fontSize: 12, color: Colors.black)),
                                  ])),
                          UIHelper.verticalSpaceSmall(),
                        ],
                      ),
                    ),
                    UIHelper.verticalSpaceSmall(),
                  ])),
        ],
      ),
    );
  }
}

class Details extends StatelessWidget {
  int _counter = 0;
  bool isMore = false;
  Color primaryColor = Color(0xffcbf3f0);
  Color secondaryColor = Color(0xff368f8b);
  List<double> ratings = [0.1, 0.3, 0.5, 0.7, 0.9];

  List<List<String>> _generateData() {
    int numberOfGroups = 3;
    List<List<String>> results = <List<String>>[];
    for (int i = 0; i < numberOfGroups; i++) {
      // List<String> items = List<String>();
      // for (int j = 0; j < 1; j++) {
      //   items.add("Item $j in group $i");
      // }
      results.add([
        "Everything’s a widget in Flutter… so wouldn’t it be nice to know how to make your own There are several methods to create custom widgets, but the most basic is to combine simple existing widgets into the more complex widget that you want. This is called composition."
      ]);
    }
    return results;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: SingleChildScrollView(
                child: Column(
      children: [
        SizedBox(
          height: 10,
        ),
        _SearchView(),
        SizedBox(
          height: 10,
        ),
        Container(
          margin: EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
          child: Image.asset(
            "assets/banner1.jpeg",
            fit: BoxFit.scaleDown,
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text("Intense Cleaning",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                      Row(children: [
                        Icon(
                          Icons.star,
                          color: Colors.black,
                          size: 15.0,
                          semanticLabel:
                              'Text to announce in accessibility modes',
                        ),
                        Text("4.7 (541.8K)",
                            style:
                                TextStyle(fontSize: 12, color: Colors.black)),
                      ])
                    ],
                  ),
                ),
                Column(children: <Widget>[
                  const AddBtnView(),
                  SizedBox(height: 5),
                  Text("6 Option Available",
                      style: TextStyle(fontSize: 13, color: Colors.black)),
                ])
              ],
            )),
        Padding(
            padding: EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
            child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                        Row(children: [
                          SizedBox(width: 4),
                          Text("₹",
                              maxLines: 2,
                              style:
                                  TextStyle(fontSize: 13, color: Colors.green)),
                          SizedBox(width: 4),
                          Text("Starts @ 123",
                              maxLines: 2, style: TextStyle(fontSize: 13)),
                          SizedBox(width: 4),
                          Image.asset(
                            "assets/clock.png",
                            width: 12,
                            height: 12,
                            color: Colors.green,
                          ),
                          Text("1hr 20 mins",
                              style:
                                  TextStyle(fontSize: 13, color: Colors.black)),
                        ])
                      ])),
                ])),
        SizedBox(width: 4),
        Container(
          height: 100,
          // Leave margin here for top bar
          padding: EdgeInsets.fromLTRB(10.0, 20.0, 10.0, 5.0),
          child: (Column(mainAxisSize: MainAxisSize.min, children: [
            Expanded(
              child: InfiniteListView.builder(
                // itemCount: 222,
                scrollDirection: Axis.horizontal,
                anchor: 0.5,
                itemBuilder: (BuildContext context, int index) {
                  return Material(
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(width: 1.0),
                          borderRadius: BorderRadius.circular(16.2),
                        ),
                        width: 140,
                        height: 40,
                        child: ListTile(
                          leading: Icon(
                            Icons.local_offer,
                            color: Colors.green,
                            size: 25,
                          ),
                          title: Text(
                            "20% offer \nCode:TRY",
                            style: TextStyle(fontSize: 10),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ])),
        ),
        Container(
          margin: EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
          child: Image.asset("assets/ser.png", fit: BoxFit.scaleDown),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text("Frequently asked questions",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                ),
              ],
            )),
        SizedBox(
          height: 10,
        ),
        ExpansionTile(
            title: Text(
              "Will I have to provide any chemicals/cleaning agents",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                      "Everything’s a widget in Flutter… so wouldn’t it be nice to know how to make your own There are several methods to create custom widgets, but the most basic is to combine simple existing widgets into the more complex widget that you want. This is called composition.",
                      style: TextStyle(fontSize: 15)))
            ]),
        Divider(),
        ExpansionTile(
            title: Text(
              "Will I have to provide any chemicals/cleaning agents",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                      "Everything’s a widget in Flutter… so wouldn’t it be nice to know how to make your own There are several methods to create custom widgets, but the most basic is to combine simple existing widgets into the more complex widget that you want. This is called composition.",
                      style: TextStyle(fontSize: 15)))
            ]),
        Divider(),
        ExpansionTile(
            title: Text(
              "Will I have to provide any chemicals/cleaning agents",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                      "Everything’s a widget in Flutter… so wouldn’t it be nice to know how to make your own There are several methods to create custom widgets, but the most basic is to combine simple existing widgets into the more complex widget that you want. This is called composition.",
                      style: TextStyle(fontSize: 15)))
            ]),
        Divider(),
        Padding(
            padding: EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text("Customer Reviews",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                ),
              ],
            )),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: SizedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "4.5",
                              style: TextStyle(fontSize: 48.0),
                            ),
                            TextSpan(
                              text: "/5",
                              style: TextStyle(
                                fontSize: 24.0,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SmoothStarRating(
                        starCount: 5,
                        rating: 4.5,
                        size: 28.0,
                        color: Colors.black,
                        borderColor: Colors.black,
                      ),
                      SizedBox(height: 16.0),
                      Text(
                        "618.9K Reviews",
                        style: TextStyle(
                          fontSize: 15.0,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )),
        SizedBox(height: 10),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: ListView.builder(
            shrinkWrap: true,
            reverse: true,
            itemCount: 5,
            itemBuilder: (context, index) {
              return Row(
                children: [
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "${index + 1}",
                    style: TextStyle(fontSize: 15.0),
                  ),
                  SizedBox(width: 4.0),
                  Icon(Icons.star, color: Colors.black),
                  SizedBox(width: 8.0),
                  LinearPercentIndicator(
                    lineHeight: 3.0,
                    // linearStrokeCap: LinearStrokeCap.roundAll,
                    width: MediaQuery.of(context).size.width * 0.6,
                    animation: true,
                    animationDuration: 2500,
                    percent: ratings[index],
                    progressColor: Colors.black,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "29.8K",
                    style: TextStyle(fontSize: 15.0),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                ],
              );
            },
          ),
        ),
        SizedBox(height: 10),
        ReviewUI(
          image: reviewList[0].image,
          name: reviewList[0].name,
          date: reviewList[0].date,
          comment: reviewList[0].comment,
          rating: reviewList[0].rating,
          onPressed: () => print("More Action "),
          isLess: isMore,
        ),
        SizedBox(
          height: 20,
        ),
        Divider(
          thickness: 5,
        ),
        Center(
          child: FloatingActionButton.extended(
              extendedPadding: const EdgeInsets.only(
                  left: 120, right: 120, top: 20, bottom: 20),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page1()),
                );
              },
              label: Text("Proceed")),
        ),
        SizedBox(
          height: 20,
        ),
      ],
    ))));
  }
}

var check = false;

class Page2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(15),
            child: Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Order Summary",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                )),
          ),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Intense bathroom \ncleaning",
                style: TextStyle(fontSize: 15),
              ),
              SizedBox(
                width: 5,
              ),
              ElevatedButton(onPressed: () {}, child: Text("Add")),
              SizedBox(
                width: 5,
              ),
              Text(
                "₹499",
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                " Plus Memebership",
                style: TextStyle(fontSize: 15),
              ),
              SizedBox(
                width: 5,
              ),
              ElevatedButton(onPressed: () {}, child: Text("Remove")),
              SizedBox(
                width: 5,
              ),
              Text(
                "₹299",
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
          Divider(),
          Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.fromLTRB(15, 0, 0, 0),
              child: Text(
                "Frequently added together",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              )),
          Container(
            height: 220,
            // Leave margin here for top bar
            padding: EdgeInsets.fromLTRB(10.0, 20.0, 10.0, 5.0),
            child: (Column(mainAxisSize: MainAxisSize.min, children: [
              Expanded(
                child: InfiniteListView.builder(
                  // itemCount: 222,
                  scrollDirection: Axis.horizontal,
                  anchor: 0.5,
                  itemBuilder: (BuildContext context, int index) {
                    return Material(
                      child: InkWell(
                        onTap: () {},
                        child: Container(
                            margin: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              border: Border.all(width: 1.0),
                              borderRadius: BorderRadius.circular(16.2),
                            ),
                            width: 100,
                            height: 40,
                            child: Column(
                              children: [
                                ClipRRect(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(16.2),
                                      topLeft: Radius.circular(16.2),
                                    ),
                                    child: Image.asset("assets/banner3.jpeg",
                                        fit: BoxFit.fitWidth)),
                                SizedBox(height: 10),
                                Text(
                                  "Ceiling fan\nclearing",
                                  style: TextStyle(fontSize: 12),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  "₹299",
                                  style: TextStyle(fontSize: 12),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 6.0, horizontal: 25.0),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                  ),
                                  child: Text(
                                    'Add',
                                    style: Theme.of(context)
                                        .textTheme
                                        .subtitle2
                                        .copyWith(color: Color(0xFF1971C2)),
                                  ),
                                )
                              ],
                            )),
                      ),
                    );
                  },
                ),
              ),
            ])),
          ),
          Divider(),
          Column(
            children: [
              SizedBox(
                height: 5,
              ),
              Container(
                  alignment: Alignment.centerLeft,
                  margin: EdgeInsets.fromLTRB(15, 0, 0, 0),
                  child: Text(
                    "Delivery Instructions",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  )),
              Row(
                children: [
                  Checkbox(
                      value: check,
                      onChanged: (vl) {
                        check = vl;
                      }),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "Avoid calling before reaching the station",
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              )
            ],
          ),
          Divider(),
          SizedBox(
            height: 5,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.local_offer),
              SizedBox(
                width: 10,
              ),
              Text(
                "Coupons and offer",
                style: TextStyle(fontSize: 15),
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                "6 offers",
                style: TextStyle(fontSize: 15),
              ),
              SizedBox(
                width: 10,
              ),
              Icon(Icons.arrow_forward_ios_rounded),
            ],
          ),
          Divider(),
          Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    "Payment Summary",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Item total",
                        style: TextStyle(fontSize: 15),
                      ),
                      Text(
                        "₹499",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Membership Discount",
                        style: TextStyle(fontSize: 15),
                      ),
                      Text(
                        "-₹75",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Taxes and Fee",
                        style: TextStyle(fontSize: 15),
                      ),
                      Text(
                        "₹49",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Divider(
                    thickness: 4,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total",
                        style: TextStyle(fontSize: 15),
                      ),
                      Text(
                        "₹473",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                ],
              )),
          Divider(
            thickness: 5,
          ),
          Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    "Add a tip to thank the Professional",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6.0, horizontal: 25.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text(
                          '₹20',
                          style: Theme.of(context)
                              .textTheme
                              .subtitle2
                              .copyWith(color: Colors.black),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6.0, horizontal: 25.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text(
                          '₹30',
                          style: Theme.of(context)
                              .textTheme
                              .subtitle2
                              .copyWith(color: Colors.black),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6.0, horizontal: 25.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text(
                          'Custom',
                          style: Theme.of(context)
                              .textTheme
                              .subtitle2
                              .copyWith(color: Colors.black),
                        ),
                      )
                    ],
                  ),
                ],
              )),
          Divider(
            thickness: 5,
          ),
          FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page3()),
                );
              },
              label: Text("Add address and slot"))
        ],
      ),
    )));
  }
}

class Page1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: SingleChildScrollView(
                child: Column(
      children: [
        Padding(
          padding: EdgeInsets.all(15),
          child: Text(
            "Save 15% on every order + top rated professionals",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
        ),
        Row(
          children: [
            SizedBox(
              width: 15,
            ),
            Image.asset("assets/coin.png"),
            SizedBox(
              width: 5,
            ),
            Text(
              " You will save ₹75 on this order",
              style: TextStyle(fontSize: 15, color: Colors.green),
            ),
          ],
        ),
        Container(
            margin: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(width: 1.0),
              borderRadius: BorderRadius.circular(16.2),
            ),
            child: Padding(
                padding: EdgeInsets.fromLTRB(15.0, 0.0, 15.0, 0.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: <Widget>[
                          SizedBox(height: 10),
                          Text("Bought 5 Lakh+ Times",
                              style:
                                  TextStyle(color: Colors.green, fontSize: 15)),
                          SizedBox(height: 10),
                          Text("12 months",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 15)),
                          SizedBox(height: 10),
                          Row(children: [
                            Text("₹299", style: TextStyle(fontSize: 15)),
                            Text("₹999",
                                style: TextStyle(
                                    fontSize: 15,
                                    decoration: TextDecoration.lineThrough)),
                          ]),
                          SizedBox(height: 10),
                        ])),
                    Column(children: <Widget>[
                      SizedBox(height: 30),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6.0, horizontal: 25.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text(
                          'Remove',
                          style: Theme.of(context)
                              .textTheme
                              .subtitle2
                              .copyWith(color: Color(0xFF1971C2)),
                        ),
                      )
                    ])
                  ],
                ))),
        SizedBox(
          height: 5,
        ),
        Container(
            margin: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(width: 1.0),
              borderRadius: BorderRadius.circular(16.2),
            ),
            child: Padding(
                padding: EdgeInsets.fromLTRB(15.0, 0.0, 15.0, 0.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: <Widget>[
                          SizedBox(height: 10),
                          SizedBox(height: 10),
                          Text("6 months",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 15)),
                          SizedBox(height: 10),
                          Row(children: [
                            Text("₹249", style: TextStyle(fontSize: 15)),
                            Text("₹699",
                                style: TextStyle(
                                    fontSize: 15,
                                    decoration: TextDecoration.lineThrough)),
                          ]),
                          SizedBox(height: 15),
                        ])),
                    Column(children: <Widget>[
                      SizedBox(height: 30),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6.0, horizontal: 25.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text(
                          'Add',
                          style: Theme.of(context)
                              .textTheme
                              .subtitle2
                              .copyWith(color: Color(0xFF1971C2)),
                        ),
                      )
                    ])
                  ],
                ))),
        SizedBox(
          height: 10,
        ),
        Center(
          child: Text("No I will pay full price ->",
              style: TextStyle(
                  fontSize: 15,
                  color: Colors.brown,
                  fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 10,
        ),
        Divider(
          height: 20,
        ),
        Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                  padding: EdgeInsets.all(15),
                  child: Text("Other benefits",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15))),
              Padding(
                padding: EdgeInsets.all(15),
                child: Text("100% moneyback guanrantee",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    )),
              ),
              Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                      "If you save less than your membership price we refund you the difference",
                      style: TextStyle(
                        fontSize: 15,
                      ))),
              SizedBox(height: 15),
            ]),
        Divider(
          thickness: 5,
        ),
        Row(children: [
          SizedBox(
            width: 15,
          ),
          Text("₹723", style: TextStyle(fontSize: 15)),
          SizedBox(
            width: 5,
          ),
          Text("₹1423",
              style: TextStyle(
                  fontSize: 15, decoration: TextDecoration.lineThrough)),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.3,
          ),
          FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page2()),
                );
              },
              label: Text("Proceed"),
              icon: Icon(
                Icons.arrow_forward,
              ))
        ]),
        Divider(
          thickness: 5,
        ),
      ],
    ))));
  }
}

class Page3 extends StatefulWidget {
  @override
  State<Page3> createState() => _BookingCalendarDemoAppState();
}

class _BookingCalendarDemoAppState extends State<Page3> {
  final now = DateTime.now();
  BookingService mockBookingService;

  @override
  void initState() {
    super.initState();
    // DateTime.now().startOfDay
    // DateTime.now().endOfDay
    mockBookingService = BookingService(
        serviceName: 'Mock Service',
        serviceDuration: 30,
        bookingEnd: DateTime(now.year, now.month, now.day, 18, 0),
        bookingStart: DateTime(now.year, now.month, now.day, 8, 0));
  }

  Stream<dynamic> getBookingStreamMock({DateTime end, DateTime start}) {
    return Stream.value([]);
  }

  Future<dynamic> uploadBookingMock({BookingService newBooking}) async {
    await Future.delayed(const Duration(seconds: 1));
    converted.add(DateTimeRange(
        start: newBooking.bookingStart, end: newBooking.bookingEnd));
    print('${newBooking.toJson()} has been uploaded');
  }

  List<DateTimeRange> converted = [];

  List<DateTimeRange> convertStreamResultMock({dynamic streamResult}) {
    ///here you can parse the streamresult and convert to [List<DateTimeRange>]
    DateTime first = now;
    DateTime second = now.add(const Duration(minutes: 55));
    DateTime third = now.subtract(const Duration(minutes: 240));
    DateTime fourth = now.subtract(const Duration(minutes: 500));
    converted.add(
        DateTimeRange(start: first, end: now.add(const Duration(minutes: 30))));
    converted.add(DateTimeRange(
        start: second, end: second.add(const Duration(minutes: 23))));
    converted.add(DateTimeRange(
        start: third, end: third.add(const Duration(minutes: 15))));
    converted.add(DateTimeRange(
        start: fourth, end: fourth.add(const Duration(minutes: 50))));
    return converted;
  }

  List<DateTimeRange> pauseSlots = [
    DateTimeRange(
        start: DateTime.now().add(const Duration(minutes: 5)),
        end: DateTime.now().add(const Duration(minutes: 60)))
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Booking Calendar Demo',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: Scaffold(
          body: Center(
            child: BookingCalendar(
              bookingService: mockBookingService,
              convertStreamResultToDateTimeRanges: convertStreamResultMock,
              getBookingStream: getBookingStreamMock,
              uploadBooking: uploadBookingMock,
              pauseSlots: pauseSlots,
              pauseSlotText: 'LUNCH',
              hideBreakTime: false,
            ),
          ),
        ));
  }
}
