import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:service_provider/SubScreen/MenuScreen.dart';
import 'package:service_provider/const.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../DecideScreen.dart';
import '../splash.dart';
import 'category.dart';

class OrderScreen extends StatelessWidget {
  final List<String> options = [
    "Pro",
    "Rating: 4.0+",
    "Max Saftey",
    "Fastest Delivery",
    "Offers",
    "TakeAway",
    "Popular"
  ];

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
              margin: EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.0),
                  boxShadow: [
                    new BoxShadow(
                        color: Color.fromARGB(100, 0, 0, 0),
                        blurRadius: 5.0,
                        offset: Offset(5.0, 5.0))
                  ],
                  border: Border.all(
                      width: 2.0,
                      style: BorderStyle.solid,
                      color: Color.fromARGB(255, 0, 0, 0)),
                  image: DecorationImage(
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
    final List<Widget> imageSliders = imgList
        .map(
          (item) => Container(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 180,
                    width: 350,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage("assets/banner3.jpeg"),
                          fit: BoxFit.cover),
                    ),
                  ),
                ),
                // const Text(
                //   "Diamond",
                //   style: TextStyle(
                //     color: Colors.black,
                //     fontSize: 15,
                //   ),
                // ),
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

              SizedBox(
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
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage("assets/pi3.png"))),
                      ),
                      SizedBox(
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
                child: Text(
                  "Recent Orders",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(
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
                                      color: Colors
                                          .blue, //                   <--- border color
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
                                decoration: BoxDecoration(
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
                                      color: Colors
                                          .blue, //                   <--- border color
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
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(fontSize: 13),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: [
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
              SizedBox(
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
                                      color: Colors
                                          .blue, //                   <--- border color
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
                                decoration: BoxDecoration(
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
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 13),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: [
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
                                      color: Colors
                                          .blue, //                   <--- border color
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
                                decoration: BoxDecoration(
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
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 13),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: [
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

              SizedBox(
                height: 20,
              ),
              Container(
                width: size.width / 1.2,
                child: Text(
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
                  child: GridView.count(
                    primary: false,
                    padding: const EdgeInsets.all(20),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    crossAxisCount: 3,
                    children: <Widget>[
                      GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                                context: context,
                                builder: (context) => Container(
                                      color: Colors.white,
                                      height: 350,
                                      width: double.infinity,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: <Widget>[
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "Categories",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ));
                          },
                          child: Container(
                            height: size.height / 3,
                            width: size.width / 5,
                            child: Column(
                              children: [
                                Container(
                                  height: size.height / 10,
                                  width: size.height / 10,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(100.0),
                                      boxShadow: [
                                        new BoxShadow(
                                            color: Color.fromARGB(100, 0, 0, 0),
                                            blurRadius: 5.0,
                                            offset: Offset(5.0, 5.0))
                                      ],
                                      border: Border.all(
                                          width: 2.0,
                                          style: BorderStyle.solid,
                                          color: Color.fromARGB(255, 0, 0, 0)),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                              "assets/banner2.jpeg"))),
                                ),
                                Text(
                                  foodItemList[0].name,
                                  style: TextStyle(fontWeight: FontWeight.w500),
                                )
                              ],
                            ),
                          )),
                      GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                                context: context,
                                builder: (context) => Container(
                                      color: Colors.white,
                                      height: 350,
                                      width: double.infinity,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: <Widget>[
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "Categories",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ));
                          },
                          child: Container(
                            height: size.height / 3,
                            width: size.width / 5,
                            child: Column(
                              children: [
                                Container(
                                  height: size.height / 10,
                                  width: size.height / 10,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(100.0),
                                      boxShadow: [
                                        new BoxShadow(
                                            color: Color.fromARGB(100, 0, 0, 0),
                                            blurRadius: 5.0,
                                            offset: Offset(5.0, 5.0))
                                      ],
                                      border: Border.all(
                                          width: 2.0,
                                          style: BorderStyle.solid,
                                          color: Color.fromARGB(255, 0, 0, 0)),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                              "assets/banner2.jpeg"))),
                                ),
                                Text(
                                  foodItemList[1].name,
                                  style: TextStyle(fontWeight: FontWeight.w500),
                                )
                              ],
                            ),
                          )),
                      GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                                context: context,
                                builder: (context) => Container(
                                      color: Colors.white,
                                      height: 350,
                                      width: double.infinity,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: <Widget>[
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "Categories",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ));
                          },
                          child: Container(
                            height: size.height / 3,
                            width: size.width / 5,
                            child: Column(
                              children: [
                                Container(
                                  height: size.height / 10,
                                  width: size.height / 10,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(100.0),
                                      boxShadow: [
                                        new BoxShadow(
                                            color: Color.fromARGB(100, 0, 0, 0),
                                            blurRadius: 5.0,
                                            offset: Offset(5.0, 5.0))
                                      ],
                                      border: Border.all(
                                          width: 2.0,
                                          style: BorderStyle.solid,
                                          color: Color.fromARGB(255, 0, 0, 0)),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                              "assets/banner2.jpeg"))),
                                ),
                                Text(
                                  foodItemList[2].name,
                                  style: TextStyle(fontWeight: FontWeight.w500),
                                )
                              ],
                            ),
                          )),
                      GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                                context: context,
                                builder: (context) => Container(
                                      color: Colors.white,
                                      height: 350,
                                      width: double.infinity,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: <Widget>[
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "Categories",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ));
                          },
                          child: Container(
                            height: size.height / 3,
                            width: size.width / 5,
                            child: Column(
                              children: [
                                Container(
                                  height: size.height / 10,
                                  width: size.height / 10,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(100.0),
                                      boxShadow: [
                                        new BoxShadow(
                                            color: Color.fromARGB(100, 0, 0, 0),
                                            blurRadius: 5.0,
                                            offset: Offset(5.0, 5.0))
                                      ],
                                      border: Border.all(
                                          width: 2.0,
                                          style: BorderStyle.solid,
                                          color: Color.fromARGB(255, 0, 0, 0)),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                              "assets/banner2.jpeg"))),
                                ),
                                Text(
                                  foodItemList[3].name,
                                  style: TextStyle(fontWeight: FontWeight.w500),
                                )
                              ],
                            ),
                          )),
                      GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                                context: context,
                                builder: (context) => Container(
                                      color: Colors.white,
                                      height: 350,
                                      width: double.infinity,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: <Widget>[
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "Categories",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ));
                          },
                          child: Container(
                            height: size.height / 3,
                            width: size.width / 5,
                            child: Column(
                              children: [
                                Container(
                                  height: size.height / 10,
                                  width: size.height / 10,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(100.0),
                                      boxShadow: [
                                        new BoxShadow(
                                            color: Color.fromARGB(100, 0, 0, 0),
                                            blurRadius: 5.0,
                                            offset: Offset(5.0, 5.0))
                                      ],
                                      border: Border.all(
                                          width: 2.0,
                                          style: BorderStyle.solid,
                                          color: Color.fromARGB(255, 0, 0, 0)),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                              "assets/banner2.jpeg"))),
                                ),
                                Text(
                                  foodItemList[4].name,
                                  style: TextStyle(fontWeight: FontWeight.w500),
                                )
                              ],
                            ),
                          )),
                      GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                                context: context,
                                builder: (context) => Container(
                                      color: Colors.white,
                                      height: 350,
                                      width: double.infinity,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: <Widget>[
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "Categories",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                child: Container(
                                                  height: 150,
                                                  width: size.width / 5,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 70,
                                                        width: size.height / 10,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                                boxShadow: [
                                                                  new BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              100,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      blurRadius:
                                                                          5.0,
                                                                      offset: Offset(
                                                                          5.0,
                                                                          5.0))
                                                                ],
                                                                border: Border.all(
                                                                    width: 2.0,
                                                                    style: BorderStyle
                                                                        .solid,
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            0,
                                                                            0,
                                                                            0)),
                                                                image: DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: AssetImage(
                                                                        "assets/banner2.jpeg"))),
                                                      ),
                                                      Text(
                                                        foodItemList[5].name,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            MyApp()),
                                                  );
                                                },
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ));
                          },
                          child: Container(
                            height: size.height / 3,
                            width: size.width / 5,
                            child: Column(
                              children: [
                                Container(
                                  height: size.height / 10,
                                  width: size.height / 10,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(100.0),
                                      boxShadow: [
                                        new BoxShadow(
                                            color: Color.fromARGB(100, 0, 0, 0),
                                            blurRadius: 5.0,
                                            offset: Offset(5.0, 5.0))
                                      ],
                                      border: Border.all(
                                          width: 2.0,
                                          style: BorderStyle.solid,
                                          color: Color.fromARGB(255, 0, 0, 0)),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                              "assets/banner2.jpeg"))),
                                ),
                                Text(
                                  foodItemList[5].name,
                                  style: TextStyle(fontWeight: FontWeight.w500),
                                )
                              ],
                            ),
                          ))
                    ],
                  )),

              SizedBox(
                height: 15,
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Container(
                  height: 50.0,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xFF1971C2),
                          style: BorderStyle.solid,
                          width: 1.0,
                        ),
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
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
              SizedBox(
                height: 25,
              ),

              Container(
                width: size.width / 1.2,
                child: Text(
                  "Featured services",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(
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
                                      color: Colors
                                          .blue, //                   <--- border color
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
                                decoration: BoxDecoration(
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
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 13),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: [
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
                                      color: Colors
                                          .blue, //                   <--- border color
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
                                decoration: BoxDecoration(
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
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "Stress Reduction\nTherapy + Free Head \n Massage",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 13),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(children: [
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

              SizedBox(height: 20),

              Container(
                width: size.width / 1.2,
                child: Text(
                  "Explore Categories",
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.black,
                    //fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: 10),

              // restaurantsAvalible(size),

              Card(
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
                            restaurantList[0].title,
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
                              restaurantList[0].rating,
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
                        "${restaurantList[0].locations}   \t\t\t\t\t\t\t\t\t\t\t\t\t\t  ${restaurantList[0].price} for one",
                        style: TextStyle(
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
                            restaurantList[0].title,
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
                              restaurantList[0].rating,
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
                        "${restaurantList[0].locations}   \t\t\t\t\t\t\t\t\t\t\t\t\t\t  ${restaurantList[0].price} for one",
                        style: TextStyle(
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
            padding: const EdgeInsets.all(10.0),
            child: Icon(
              Icons.add_location,
              color: Color(0xFF1971C2),
            ),
          ),
          Text(
            "Add Your Location Here",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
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
}
