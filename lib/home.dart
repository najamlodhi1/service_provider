import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';


class HomePage extends StatefulWidget {
  const HomePage({Key key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    List<String> citiies= ["Indore","Mumbai","Bangalore","Chennai","Bhopal","Ahmedabad"];
    List<Widget> widgets = [];
    for(var x = 0 ; x < 6 ; x++){
      widgets.add(


          Column(
              children: [
                Container(
                  height: 60.0,
                  width: 60.0,
                  margin: EdgeInsets.all(
                      6.0
                  ),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100.0),
                      boxShadow:[
                        new BoxShadow(
                            color: Color.fromARGB(100, 0, 0, 0),
                            blurRadius: 5.0,
                            offset: Offset(5.0, 5.0)
                        )
                      ],
                      border: Border.all(
                          width: 2.0,
                          style:BorderStyle.solid ,
                          color: Color.fromARGB(255, 0 , 0, 0)
                      ),
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage("https://images.unsplash.com/photo-1519985176271-adb1088fa94cixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=a0c8d632e977f94e5d312d9893258f59&auto=format&fit=crop&w=1355&q=80"
                          )
                      )
                  ),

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
        .map((item) => Container(
      child: Container(
        margin: EdgeInsets.all(5.0),
        child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(20.0)),
            child: Stack(
              children: <Widget>[
                Image.asset(item, fit: BoxFit.cover, width: 1000.0),

              ],
            )),
      ),
    ))
        .toList();
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: true,
            snap: false,
            centerTitle: false,
            title: const Text(""),
            actions: [
              IconButton(
                icon: const Icon(Icons.contacts),
                onPressed: () {},
              ),
            ],
            bottom: AppBar(
              title: Container(
                width: double.infinity,
                height: 40,
                color: Colors.white,
                child: const Center(
                  child: TextField(
                    decoration: InputDecoration(
                        hintText: 'Search by name or services',
                        prefixIcon: Icon(Icons.search),
                        suffixIcon: Icon(Icons.mic)),
                  ),
                ),
              ),
            ),
          ),
          // Other Sliver Widgets
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                  height: 120.0,

                  child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.all(5.0),
                      children: widgets
                  )
              ),
              SizedBox(height:30),
              Expanded(
                child: CarouselSlider(
                  items: imageSliders,

                  options: CarouselOptions(
                      autoPlay: true,
                      enlargeCenterPage: true,
                      aspectRatio: 2.0,
                      onPageChanged: (index, reason) {

                      }),
                ),
              ),
              Container(
                  height: 50.0,
                  child: ListTile(
                    leading: Text("Recent Orders",style: TextStyle(fontWeight: FontWeight.bold),),
                    trailing: Icon(Icons.chevron_right,color: Colors.black,),
                  )
              ),


                                Container(
                  height: 200.0,
                  padding: EdgeInsets.only(left: 10.0),
                  child: ListView.builder(
                    itemBuilder:(context,index){
                      return Padding(
                          padding: EdgeInsets.only(right: 15.0,top: 10.0,bottom: 10.0),
                          child:
                         Column(
                          children: [
                          Container(
                            width: 300.0,
                            height: 100,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
                                color: Colors.black12,
                                image: DecorationImage(image: AssetImage("assets/banner3.jpeg",),fit: BoxFit.cover),
                                shape: BoxShape.rectangle,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 5.0,
                                    color: Colors.black38,
                                  )
                                ]
                            ),
                          ) ,
SizedBox(height:20),
                            Text("Order 1")
                          ]),
                      );
                    },
                    scrollDirection: Axis.horizontal,
                    itemCount: 20,
                    addAutomaticKeepAlives: true,
                  )
              ),

              Container(height: 50.0,
                  child: ListTile(
                    leading: Text("Categories Section",style: TextStyle(fontWeight: FontWeight.bold),),
                    trailing: Icon(Icons.chevron_right,color: Colors.black,),
                  )
              ),
    Container(
                  height: 200.0,
                  padding: EdgeInsets.only(left: 10.0),
                  child: ListView.builder(
                    itemBuilder:(context,index){
                      return Padding(
                          padding: EdgeInsets.only(right: 15.0,top: 10.0,bottom: 10.0),
                          child:

                          Column(
                      children: [Container(
                        width: 300.0,
                            height: 100,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
                                color: Colors.black12,
                                image: DecorationImage(image: AssetImage("assets/banner3.jpeg",),fit: BoxFit.cover),
                                shape: BoxShape.rectangle,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 5.0,
                                    color: Colors.black38,
                                  )
                                ]

                            ),
                          ),
                        SizedBox(height:20),

                        Text("Category 1"),


                      ])
                      );
                    },
                    scrollDirection: Axis.horizontal,
                    itemCount: 20,
                    addAutomaticKeepAlives: true,
                    cacheExtent: 1000.0,
                  )
              ),

            ]),
          ),
        ],
      ),
    );
  }
}


