import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_google_places_sdk/flutter_google_places_sdk.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:service_provider/const.dart';
import 'package:uuid/uuid.dart';

import '../DecideScreen.dart';
import 'ChildCategory.dart';

const String kGoogleApiKey = "AIzaSyDuKH1jJnm33HtvgWoMy_qp5d3j-_U-xS8";

class OrderScreen extends StatefulWidget {
  const OrderScreen({Key key}) : super(key: key);

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  FlutterGooglePlacesSdk _places;

  // VideoPlayerController _controller;
  final TextEditingController locationController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  TextEditingController name = TextEditingController();
  List<AutocompletePrediction> _predictions;
  String title;
  String _streetNumber = '';
  String _street = '';
  String _city = '';
  String _zipCode = '';
  bool isLoading = false;

  var uuid = Uuid();
  String _sessionToken = '12345';

  final List<String> options = [
    "Pro",
    "Rating: 4.0+",
    "Max Saftey",
    "Fastest Delivery",
    "Offers",
    "TakeAway",
    "Popular"
  ];

  double lat;
  double long;
  String address = "";

  List bannerImages = [];
  List<String> all = [];
  List<String> bannerImageList = [];

  List categoryList = [];
  List<String> categoryImageList = [];
  List<String> categoryNameList = [];

  List subCategoryList = [];
  List<String> subCategoryImageList = [];
  List<String> subCategoryNameList = [];

  List childCategoryList = [];
  List<String> childCategoryImageList = [];
  List<String> childCategoryNameList = [];

  // List<AutocompletePrediction> placesPridiction = [];

  @override
  void initState() {
    super.initState();

    _places = FlutterGooglePlacesSdk(
      "AIzaSyDuKH1jJnm33HtvgWoMy_qp5d3j-_U-xS8",
    );
    _places.isInitialized().then((value) {
      debugPrint('Places Initialized: $value');
    });
    name.addListener(() {
      onChanged();
    });
    _fetchbannerImageList123();
  }

  void onChanged() {
    if (_sessionToken == null) {
      setState(() {
        _sessionToken = uuid.v4();
      });
    }
    getSuggestion(name.text);
  }

  List<dynamic> placesList = [];

  void getSuggestion(String input) async {
    final result = await _places.findAutocompletePredictions(input);
    setState(() {
      _predictions = result.predictions;
      print('Result${result.predictions}');
    });
  }

  Widget _buildPredictionItem(AutocompletePrediction item) {
    return InkWell(
      // onTap: () => _onItemClicked(item),
      onTap: () {
        _onItemClicked(item);
        Navigator.pop(context);
      },

      child: Column(children: [
        Text(item.primaryText + ' - ' + item.secondaryText),
        const Divider(thickness: 2),
      ]),
    );
  }

  void _onItemClicked(AutocompletePrediction item) {
    locationController.text = item.primaryText;
    // name.text = item.primaryText;
  }
  //
  // void _fetchbannerImageList() async {
  //   try {
  //     CollectionReference _cat =
  //         FirebaseFirestore.instance.collection("banner");
  //     QuerySnapshot querySnapshot = await _cat.get();
  //     bannerImages = querySnapshot.docs.map((doc) => doc.data()).toList();
  //
  //     for (var i = 0; i < bannerImages.length; i++) {
  //       bannerImageList.add(bannerImages[i]['image']);
  //     }
  //   } catch (e) {
  //     print(e);
  //   }
  // }

  void _fetchbannerImageList123() async {
    await FirebaseFirestore.instance.collection('banner').get().then((value) {
      setState(() {
        all = List.generate(value.size, (index) {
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
    final size = MediaQuery.of(context).size;
    List<String> citiies = [
      "Indore",
      "Mumbai",
      "Bangalore",
      "Chennai",
      "Bhopal",
      "Ahmedabad"
    ];
    List<Widget> widgets = [];
    for (var x = 0; x < 6; x++) {
      widgets.add(
        Column(
          children: [
            Container(
              height: 60.0,
              width: 60.0,
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.0),
                  boxShadow: const [
                    BoxShadow(
                        color: Color.fromARGB(100, 0, 0, 0),
                        blurRadius: 5.0,
                        offset: Offset(5.0, 5.0))
                  ],
                  border: Border.all(
                      width: 2.0,
                      style: BorderStyle.solid,
                      color: const Color.fromARGB(255, 0, 0, 0)),
                  image: const DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(
                          "https://unsplash.com/photos/DgerlRDx5Uc"))),
            ),
            Text(citiies[x]),
          ],
        ),
      );
    }
    final List<String> imgList = [
      "assets/banner1.jpeg",
      "assets/banner2.jpeg",
      "assets/banner1.jpeg"
    ];
    final List<Widget> imageSliders = all
        .map(
          (item) => Container(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 180,
                    width: 350,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                          image: NetworkImage(item), fit: BoxFit.cover),
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
        .toList();
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              header(size, context),
              searchBar(size),
              const SizedBox(
                height: 20,
              ),
              Stack(children: [
                Container(
                  margin: const EdgeInsets.all(15),
                  height: 250,
                  width: MediaQuery.of(context).size.width,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage("assets/pi4.gif"))),
                ),
                SizedBox(
                  height: size.height / 35,
                ),
                Container(
                  alignment: Alignment.topCenter,
                  padding: new EdgeInsets.only(top: 220, right: 20.0, left: 10),
                  child: Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      Container(
                        alignment: Alignment.topCenter,
                        width: size.width / 4,
                        height: size.width / 4,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage("assets/pi2.png"))),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Container(
                        width: size.width / 4,
                        height: size.width / 4,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage("assets/pi3.png"))),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Container(
                        width: size.width / 4,
                        height: size.width / 4,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage("assets/pi5.png"))),
                      )
                    ],
                  ),
                )
              ]),
              SizedBox(
                height: size.height / 35,
              ),
              Container(
                width: size.width / 1.2,
                child: const Text(
                  "Recent Orders",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              CarouselSlider(
                items: <Widget>[
                  Container(
                      height: 230,
                      child: Stack(children: [
                        Positioned(
                            top: 0,
                            left: 0,
                            child: Material(
                              child: Container(
                                  height: 180,
                                  width:
                                      MediaQuery.of(context).size.width * 0.8,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Colors.blue,
                                      //                   <--- border color
                                      width: 5.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.3),
                                          offset: new Offset(-10.0, 10.0),
                                          blurRadius: 20.0,
                                          spreadRadius: 4.0)
                                    ],
                                  )),
                            )),
                        Positioned(
                            top: 20,
                            left: 10,
                            bottom: 20,
                            child: Card(
                              shadowColor: Colors.grey.withOpacity(0.5),
                              shape: const RoundedRectangleBorder(),
                              child: Container(
                                height: 150,
                                width: 130,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage("assets/pic2.png"))),
                              ),
                            )),
                        Positioned(
                            top: 20,
                            left: 130,
                            child: Container(
                              height: 150,
                              width: 160,
                              child: Column(
                                children: [
                                  Container(
                                    height: size.height / 25,
                                    width: size.width / 7,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.green,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      restaurantList[0].rating,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(fontSize: 13),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: const [
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Text(
                                      "₹1022",
                                      style: TextStyle(fontSize: 13),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "₹1200",
                                      style: TextStyle(
                                          fontSize: 13,
                                          decoration:
                                              TextDecoration.lineThrough),
                                    )
                                  ]),
                                ],
                              ),
                            ))
                      ])),
                  Container(
                      height: 230,
                      child: Stack(children: [
                        Positioned(
                            top: 0,
                            left: 0,
                            child: Material(
                              child: Container(
                                  height: 180,
                                  width:
                                      MediaQuery.of(context).size.width * 0.8,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Colors.blue,
                                      //                   <--- border color
                                      width: 5.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.3),
                                          offset: new Offset(-10.0, 10.0),
                                          blurRadius: 20.0,
                                          spreadRadius: 4.0)
                                    ],
                                  )),
                            )),
                        Positioned(
                            top: 20,
                            left: 10,
                            bottom: 20,
                            child: Card(
                              shadowColor: Colors.grey.withOpacity(0.5),
                              shape: RoundedRectangleBorder(),
                              child: Container(
                                height: 150,
                                width: 130,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage("assets/pic2.png"))),
                              ),
                            )),
                        Positioned(
                            top: 20,
                            left: 130,
                            child: Container(
                              height: 150,
                              width: 160,
                              child: Column(
                                children: [
                                  Container(
                                    height: size.height / 25,
                                    width: size.width / 7,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.green,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      restaurantList[0].rating,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(fontSize: 13),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: const [
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Text(
                                      "₹1022",
                                      style: TextStyle(fontSize: 13),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "₹1200",
                                      style: TextStyle(
                                          fontSize: 13,
                                          decoration:
                                              TextDecoration.lineThrough),
                                    )
                                  ]),
                                ],
                              ),
                            ))
                      ]))
                ],
                options: CarouselOptions(
                    autoPlay: false,
                    enlargeCenterPage: true,
                    aspectRatio: 2.0,
                    onPageChanged: (index, reason) {}),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                  height: 250.0,
                  child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.all(5.0),
                      children: imageSliders)),
              const SizedBox(
                height: 20,
              ),
              SizedBox(
                height: size.height / 35,
              ),
              SizedBox(
                width: size.width / 1.2,
                child: const Text(
                  "Newly Launched",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              CarouselSlider(
                items: <Widget>[
                  Container(
                      height: 230,
                      child: Stack(children: [
                        Positioned(
                            top: 0,
                            left: 0,
                            child: Material(
                              child: Container(
                                  height: 180,
                                  width:
                                      MediaQuery.of(context).size.width * 0.8,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Colors.blue,
                                      //                   <--- border color
                                      width: 5.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.3),
                                          offset: new Offset(-10.0, 10.0),
                                          blurRadius: 20.0,
                                          spreadRadius: 4.0)
                                    ],
                                  )),
                            )),
                        Positioned(
                            top: 20,
                            left: 10,
                            bottom: 20,
                            child: Card(
                              shadowColor: Colors.grey.withOpacity(0.5),
                              shape: RoundedRectangleBorder(),
                              child: Container(
                                height: 150,
                                width: 130,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage("assets/pic2.png"))),
                              ),
                            )),
                        Positioned(
                            top: 20,
                            left: 130,
                            child: Container(
                              height: 150,
                              width: 160,
                              child: Column(
                                children: [
                                  Container(
                                    height: size.height / 25,
                                    width: size.width / 7,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.green,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      restaurantList[0].rating,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 13),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: const [
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Text(
                                      "₹1022",
                                      style: TextStyle(
                                          color: Colors.grey, fontSize: 13),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "₹1200",
                                      style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                          decoration:
                                              TextDecoration.lineThrough),
                                    )
                                  ]),
                                ],
                              ),
                            ))
                      ])),
                  Container(
                      height: 230,
                      child: Stack(children: [
                        Positioned(
                            top: 0,
                            left: 0,
                            child: Material(
                              child: Container(
                                  height: 180,
                                  width:
                                      MediaQuery.of(context).size.width * 0.8,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Colors.blue,
                                      //                   <--- border color
                                      width: 5.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.3),
                                          offset: new Offset(-10.0, 10.0),
                                          blurRadius: 20.0,
                                          spreadRadius: 4.0)
                                    ],
                                  )),
                            )),
                        Positioned(
                            top: 20,
                            left: 10,
                            bottom: 20,
                            child: Card(
                              shadowColor: Colors.grey.withOpacity(0.5),
                              shape: RoundedRectangleBorder(),
                              child: Container(
                                height: 150,
                                width: 130,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage("assets/pic2.png"))),
                              ),
                            )),
                        Positioned(
                            top: 20,
                            left: 130,
                            child: Container(
                              height: 150,
                              width: 160,
                              child: Column(
                                children: [
                                  Container(
                                    height: size.height / 25,
                                    width: size.width / 7,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.green,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      restaurantList[0].rating,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 13),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: const [
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Text(
                                      "₹1022",
                                      style: TextStyle(
                                          color: Colors.grey, fontSize: 13),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "₹1200",
                                      style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                          decoration:
                                              TextDecoration.lineThrough),
                                    )
                                  ]),
                                ],
                              ),
                            ))
                      ]))
                ],
                options: CarouselOptions(
                    autoPlay: false,
                    enlargeCenterPage: true,
                    aspectRatio: 2.0,
                    onPageChanged: (index, reason) {}),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: size.width / 1.2,
                child: const Text(
                  "Categories",
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.black,
                    //fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(
                height: size.height / 35,
              ),
              Container(
                height: size.height / 3,
                width: size.width,
                child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection("category")
                        .where('cities', arrayContains: locationController.text)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return const Text('Something went wrong');
                      } else if (snapshot.data.docs.isEmpty) {
                        // Show a message if there are no documents matching the query
                        return Align(
                            alignment: Alignment.center,

                            child: Container(child: Text('No documents found')));
                      }
                      else if (snapshot.hasData || snapshot.data != null) {
                        return GridView.builder(
                          itemCount: snapshot.data.docs.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 10.0,
                                  mainAxisSpacing: 10.0),
                          itemBuilder: (BuildContext context, int index) {
                            QueryDocumentSnapshot<dynamic> documentSnapshot =
                                snapshot.data?.docs[index];
                            return Container(
                              height: size.height / 3,
                              width: size.width / 5,
                              child: GestureDetector(
                                onTap: () async {
                                  await SubCat(documentSnapshot.id);
                                },
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      height: size.height / 10,
                                      width: size.height / 10,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(100.0),
                                          boxShadow: const [
                                            BoxShadow(
                                                color: Color.fromARGB(
                                                    100, 0, 0, 0),
                                                blurRadius: 5.0,
                                                offset: Offset(5.0, 5.0))
                                          ],
                                          border: Border.all(
                                              width: 2.0,
                                              style: BorderStyle.solid,
                                              color: const Color.fromARGB(
                                                  255, 0, 0, 0)),
                                          image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: NetworkImage(
                                                  documentSnapshot['image']))),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        documentSnapshot['name'],
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w500),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                            // Image.network(categoryImageList[index]);
                          },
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
              ),
              const SizedBox(
                height: 15,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Container(
                  height: 50.0,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFF1971C2),
                          style: BorderStyle.solid,
                          width: 1.0,
                        ),
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const <Widget>[
                          Center(
                            child: Text(
                              "See More",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.arrow_downward_sharp,
                            color: Color(0xFF1971C2),
                            size: 24.0,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              Container(
                width: size.width / 1.2,
                child: const Text(
                  "Featured services",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              CarouselSlider(
                items: <Widget>[
                  Container(
                      height: 230,
                      child: Stack(children: [
                        Positioned(
                            top: 0,
                            left: 0,
                            child: Material(
                              child: Container(
                                  height: 180,
                                  width:
                                      MediaQuery.of(context).size.width * 0.8,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Colors.blue,
                                      //                   <--- border color
                                      width: 5.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.3),
                                          offset: new Offset(-10.0, 10.0),
                                          blurRadius: 20.0,
                                          spreadRadius: 4.0)
                                    ],
                                  )),
                            )),
                        Positioned(
                            top: 20,
                            left: 10,
                            bottom: 20,
                            child: Card(
                              shadowColor: Colors.grey.withOpacity(0.5),
                              shape: const RoundedRectangleBorder(),
                              child: Container(
                                height: 150,
                                width: 130,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage("assets/pic2.png"))),
                              ),
                            )),
                        Positioned(
                            top: 20,
                            left: 130,
                            child: Container(
                              height: 150,
                              width: 160,
                              child: Column(
                                children: [
                                  Container(
                                    height: size.height / 25,
                                    width: size.width / 7,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.green,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      restaurantList[0].rating,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 13),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: const [
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Text(
                                      "₹1022",
                                      style: TextStyle(
                                          color: Colors.grey, fontSize: 13),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "₹1200",
                                      style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                          decoration:
                                              TextDecoration.lineThrough),
                                    )
                                  ]),
                                ],
                              ),
                            ))
                      ])),
                  Container(
                      height: 230,
                      child: Stack(children: [
                        Positioned(
                            top: 0,
                            left: 0,
                            child: Material(
                              child: Container(
                                  height: 180,
                                  width:
                                      MediaQuery.of(context).size.width * 0.8,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Colors.blue,
                                      //                   <--- border color
                                      width: 5.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.3),
                                          offset: new Offset(-10.0, 10.0),
                                          blurRadius: 20.0,
                                          spreadRadius: 4.0)
                                    ],
                                  )),
                            )),
                        Positioned(
                            top: 20,
                            left: 10,
                            bottom: 20,
                            child: Card(
                              shadowColor: Colors.grey.withOpacity(0.5),
                              shape: RoundedRectangleBorder(),
                              child: Container(
                                height: 150,
                                width: 130,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage("assets/pic2.png"))),
                              ),
                            )),
                        Positioned(
                            top: 20,
                            left: 130,
                            child: Container(
                              height: 150,
                              width: 160,
                              child: Column(
                                children: [
                                  Container(
                                    height: size.height / 25,
                                    width: size.width / 7,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.green,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      restaurantList[0].rating,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 13),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: const [
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Text(
                                      "₹1022",
                                      style: TextStyle(
                                          color: Colors.grey, fontSize: 13),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "₹1200",
                                      style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                          decoration:
                                              TextDecoration.lineThrough),
                                    )
                                  ]),
                                ],
                              ),
                            ))
                      ]))
                ],
                options: CarouselOptions(
                    autoPlay: false,
                    enlargeCenterPage: true,
                    aspectRatio: 2.0,
                    onPageChanged: (index, reason) {}),
              ),
              const SizedBox(height: 20),
              Container(
                width: size.width / 1.2,
                child: const Text(
                  "Explore Categories",
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.black,
                    //fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // restaurantsAvalible(size),
              Card(
                child: Column(
                  children: [
                    Container(
                      height: size.height / 4,
                      width: size.width / 1.1,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(18),
                          topRight: Radius.circular(18),
                        ),
                        image: DecorationImage(
                            image: AssetImage("assets/banner3.jpeg"),
                            fit: BoxFit.cover),
                      ),
                    ),
                    Container(
                      height: size.height / 12,
                      width: size.width / 1.2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            restaurantList[0].title,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Container(
                            height: size.height / 25,
                            width: size.width / 7,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.green,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              restaurantList[0].rating,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: size.width / 1.2,
                      child: Text(
                        "${restaurantList[0].locations}   \t\t\t\t\t\t\t\t\t\t\t\t\t\t  ${restaurantList[0].price} for one",
                        style: const TextStyle(
                          fontSize: 12.9,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Card(
                child: Column(
                  children: [
                    Container(
                      height: size.height / 4,
                      width: size.width / 1.1,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(18),
                          topRight: Radius.circular(18),
                        ),
                        image: DecorationImage(
                            image: AssetImage("assets/banner3.jpeg"),
                            fit: BoxFit.cover),
                      ),
                    ),
                    Container(
                      height: size.height / 12,
                      width: size.width / 1.2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            restaurantList[0].title,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Container(
                            height: size.height / 25,
                            width: size.width / 7,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.green,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              restaurantList[0].rating,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: size.width / 1.2,
                      child: Text(
                        "${restaurantList[0].locations}   \t\t\t\t\t\t\t\t\t\t\t\t\t\t  ${restaurantList[0].price} for one",
                        style: const TextStyle(
                          fontSize: 12.9,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> SubCat(String DocID) {
    final size = MediaQuery.of(context).size;
    showModalBottomSheet(
        context: context,
        builder: (context) => Container(
              color: Colors.white,
              height: 350,
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  const SizedBox(
                    height: 5,
                  ),
                  const Text(
                    "Sub Categories",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Container(
                    height: size.height / 3,
                    width: size.width,
                    child: StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection("sub_category")
                            .where('categoryId', isEqualTo: DocID)
                            .snapshots(),
                        builder: (context, snapshot) {
                          if (snapshot.hasError) {
                            return const Text('Something went wrong');
                          } else if (snapshot.hasData ||
                              snapshot.data != null) {
                            return GridView.builder(
                              itemCount: snapshot.data.docs.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 10.0,
                                      mainAxisSpacing: 10.0),
                              itemBuilder: (BuildContext context, int index) {
                                QueryDocumentSnapshot<dynamic>
                                    documentSnapshot =
                                    snapshot.data?.docs[index];
                                return Container(
                                  height: size.height / 3,
                                  width: size.width / 5,
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => ChildCategory(
                                                documentId: DocID)),
                                      );
                                      print("DOCID: $DocID}");
                                    },
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          height: size.height / 10,
                                          width: size.height / 10,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(100.0),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color: Color.fromARGB(
                                                        100, 0, 0, 0),
                                                    blurRadius: 5.0,
                                                    offset: Offset(5.0, 5.0))
                                              ],
                                              border: Border.all(
                                                  width: 2.0,
                                                  style: BorderStyle.solid,
                                                  color: const Color.fromARGB(
                                                      255, 0, 0, 0)),
                                              image: DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image: NetworkImage(
                                                      documentSnapshot[
                                                          'image']))),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Text(
                                            documentSnapshot['name'],
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w500),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                                // Image.network(categoryImageList[index]);
                              },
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
                  ),
                ],
              ),
            ));
  }

  Widget restaurantsAvalible(Size size) {
    return SizedBox(
        child: ListView.builder(
            shrinkWrap: true,
            itemCount: restaurantList.length,
            itemBuilder: (context, index) {
              return itemBuilder(size, index, context);
            }));
  }

  Widget itemBuilder(Size size, int index, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18.0),
      child: GestureDetector(
        onTap: () {},
        child: Card(
          child: Column(
            children: [
              Container(
                height: size.height / 4,
                width: size.width / 1.1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                  ),
                  image: DecorationImage(
                      image: AssetImage("assets/banner3.jpeg"),
                      fit: BoxFit.cover),
                ),
              ),
              Container(
                height: size.height / 12,
                width: size.width / 1.2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      restaurantList[index].title,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      height: size.height / 25,
                      width: size.width / 7,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.green,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        restaurantList[index].rating,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: size.width / 1.2,
                child: Text(
                  "${restaurantList[index].locations}   \t\t\t\t\t\t\t\t\t\t\t\t\t\t  ${restaurantList[index].price} for one",
                  style: TextStyle(
                    fontSize: 12.9,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget itemsList(Size size) {
    return Container(
      height: size.height / 2,
      width: size.width,
      child: GridView.builder(
          itemCount: foodItemList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, mainAxisSpacing: 20),
          itemBuilder: (context, index) {
            return Container();
          }),
    );
  }

  Widget offerCard(Size size) {
    return Container(
      height: size.height / 2.9,
      width: size.width / 1.1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color.fromRGBO(226, 56, 70, 1),
      ),
      child: Column(
        children: [],
      ),
    );
  }

  Widget optionsAvalible(Size size) {
    return Container(
      height: size.height / 15,
      width: size.width,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: options.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: size.height / 16,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      width: 1,
                      color: Colors.grey,
                    )),
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                child: Text(options[index]),
              ),
            );
          }),
    );
  }

  Widget searchBar(Size size) {
    return Container(
      height: size.height / 15,
      width: size.width / 1.1,
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: Colors.grey),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          SizedBox(
            width: size.width / 40,
          ),
          Icon(Icons.search, color: Color(0xFF1971C2)),
          SizedBox(
            width: size.width / 20,
          ),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search by name or services"),
            ),
          ),
          Icon(Icons.mic, color: Color(0xFF1971C2)),
        ],
      ),
    );
  }

  Widget header(Size size, BuildContext context) {
    return Container(
      height: size.height / 10,
      width: size.width,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Icon(
              Icons.add_location,
              color: Color(0xFF1971C2),
            ),
          ),
          Expanded(
            child: TextField(
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
              onChanged: (value) {
                // placesAutoComplete(value);
                address = value;
              },
              controller: locationController,
              readOnly: true,
              onTap: () {
                _determinePosition();
                showModalBottomSheet(
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  enableDrag: true,
                  context: context,
                  builder: (context) => locationBottomSheet(context),
                );
              },
              decoration: InputDecoration(
                // focusColor: Colors.black,
                hintText: 'Select Your Location Here',
                border: InputBorder.none,

                contentPadding: new EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 10.0),
                // border: OutlineInputBorder(
                //   borderRadius: BorderRadius.circular(10.0),
                // ),
                // focusedBorder: OutlineInputBorder(
                //   borderSide:
                //   const BorderSide(color: Colors.transparent, width: 1.0),
                //   borderRadius: BorderRadius.circular(10.0),
                // ),
                filled: true,
                fillColor: Colors.transparent,
              ),
              onTapOutside: (event) {
                print('onTapOutside');
                FocusScope.of(context).unfocus();
              },
            ),
          ),
          // Text(
          //   "Add Your Location Here",
          //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          // ),
          SizedBox(width: size.width * 0.1),
          IconButton(
              padding: EdgeInsets.all(0),
              icon: const Icon(Icons.logout, size: 20),
              onPressed: () {
                FirebaseAuth.instance.signOut();
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => DecideScreen()));
              }),
        ],
      ),
    );
  }

  // void placesAutoComplete(String query) async {
  //   Uri uri = Uri.https("maps.googleapis.com",
  //       'maps/api/place/autocomplete/json',  // unencoded PAth
  //       {
  //         "input": query,
  //         "key": kGoogleApiKey,
  //       });
  //
  //   String response = await NetworkUtils.fetchUrl(uri);
  //   if(response!= null){
  //     print(response);
  //     PlaceAutocompleteResponse  result = PlaceAutocompleteResponse.parseAutocompleteResult(response);
  //     if(result.predictions!=null){
  //       setState(() {
  //         // placesPridiction= result.predictions;
  //
  //       });
  //     }
  //   }
  // }

  Widget locationBottomSheet(BuildContext context) => makeDismissible(
        context,
        child: DraggableScrollableSheet(
          initialChildSize: 0.95,
          minChildSize: 0.3,
          builder: (context, scrollController) => Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20))),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 170,
                      child: const Divider(
                        height: 4,
                        thickness: 4,
                        color: Colors.black38,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5.0, left: 16),
                          child: CircleAvatar(
                            backgroundColor: Colors.transparent,
                            child: SvgPicture.asset(
                              "assets/icons/location.svg",
                              height: 16,
                              width: 16,
                              color: Color(0xFF585858),
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            "Set Location",
                            style: TextStyle(color: Colors.black, fontSize: 20),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, right: 16),
                          child: CircleAvatar(
                            backgroundColor: secondaryColor10LightTheme,
                            child: IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon:
                                  const Icon(Icons.close, color: Colors.black),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          right: 20.0, left: 20.0, top: 6.0),
                      child: Column(
                        children: [
                          Form(
                            child: Padding(
                              padding: const EdgeInsets.all(defaultPadding),
                              child: TextFormField(
                                onChanged: (value) {
                                  setState(() {
                                    isLoading = true;
                                  });
                                },
                                controller: name,
                                // onChanged: (value) {
                                //   // placesAutoComplete(value);
                                //   // address = value;
                                // },
                                // controller: addressController,
                                textInputAction: TextInputAction.search,
                                decoration: InputDecoration(
                                  hintText: "Search your location",
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    child: SvgPicture.asset(
                                      "atxssets/icons/location_pin.svg",
                                      color: secondaryColor40LightTheme,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const Divider(
                            height: 4,
                            thickness: 4,
                            color: secondaryColor5LightTheme,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(defaultPadding),
                            child: ElevatedButton.icon(
                              onPressed: () {
                                getLatLong();
                                Navigator.pop(context);

                                // placesAutoComplete("Dubai");
                                print("Address $address");
                              },
                              icon: SvgPicture.asset(
                                "assets/icons/location.svg",
                                height: 16,
                              ),
                              label: const Text("Use my Current Location"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: secondaryColor10LightTheme,
                                foregroundColor: textColorLightTheme,
                                elevation: 0,
                                fixedSize: const Size(double.infinity, 40),
                                shape: const RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                              ),
                            ),
                          ),
                          const Divider(
                            height: 4,
                            thickness: 4,
                            color: secondaryColor5LightTheme,
                          ),
                          Container(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: (_predictions ?? [])
                                  .map(_buildPredictionItem)
                                  .toList(growable: false),
                            ),
                          ),
                          // Container(
                          //   height: MediaQuery.of(context).size.height * 0.2,
                          //
                          //   // child: Expanded(
                          //   //   child: ListView.builder(
                          //   //     shrinkWrap: true,
                          //   //     scrollDirection: Axis.vertical,
                          //   //     // itemCount: placesPridiction.length,
                          //   //       itemBuilder: (context, index) =>
                          //   //           LocationListTile(
                          //   //         press: () {
                          //   //             String location = placesPridiction[index].description;
                          //   //             if (location != null) {
                          //   //               // addressController.text = location;
                          //   //               locationController.text = location;
                          //   //               Navigator.pop(context);
                          //   //             }
                          //   //         },
                          //   //         location: placesPridiction[index].description,
                          //   //       ),
                          //   //   ),
                          //   // ),
                          // ),
                        ],
                      ),
                    ),
                  ],
                )),
          ),
        ),
      );

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  getLatLong() {
    Future<Position> data = _determinePosition();
    data.then((value) {
      print("value $value");
      setState(() {
        lat = value.latitude;
        long = value.longitude;
      });

      getAddress(value.latitude, value.longitude);
    }).catchError((error) {
      print("Error $error");
    });
  }

//For convert lat long to address
  getAddress(lat, long) async {
    List<Placemark> placemarks = await placemarkFromCoordinates(lat, long);
    setState(() {
      address = "${placemarks[0].locality} ${placemarks[0].country}";

      locationController.text = address.toString();
    });

    for (int i = 0; i < placemarks.length; i++) {
      print("INDEX $i ${placemarks[i]}");
    }
  }

  Widget makeDismissible(BuildContext context, {Widget child}) =>
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Navigator.of(context).pop();
        },
        child: GestureDetector(
          onTap: () {},
          child: child,
        ),
      );
}
