import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:service_provider/views/mobile/swiggy/meat/meat_screen.dart';
import 'package:service_provider/models/popular_category.dart';
import 'package:service_provider/utils/ui_helper.dart';

class ChildCategory extends StatefulWidget {
  const ChildCategory({this.documentId});

  final String documentId;


  @override
  _VerticalSplitViewState createState() => _VerticalSplitViewState();
}

class _VerticalSplitViewState extends State<ChildCategory> {
  final _dividerWidth = 5.0;

  //from 0-1
   double _ratio;
   double _maxWidth ;

  get _width1 => _ratio * _maxWidth;

  get _width2 => (1 - _ratio) * _maxWidth;

  String docId;

  @override
  void initState() {
    super.initState();
    _ratio = 0.8;

    docId = this.widget.documentId;
  }

  @override
  Widget build(BuildContext context) {

    print("documentId   $docId");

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
              height: MediaQuery.of(context).size.height,
              child: Container(
                color: Colors.white,
                child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection("child_category")
                        .where('categoryId', isEqualTo: docId)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return const Text('Something went wrong');
                      } else if (snapshot.hasData ||
                          snapshot.data != null) {
                        return   ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: snapshot.data.docs.length,
                          itemBuilder: (context, index) {
                            QueryDocumentSnapshot<dynamic>
                            documentSnapshot = snapshot.data?.docs[index];
                            return Container(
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
                                          Image.network(
                                      documentSnapshot['image'],
                                            height: 30.0,
                                            width: 40.0,
                                            fit: BoxFit.cover,
                                          ),
                                          UIHelper.verticalSpaceSmall(),
                                           Text(
                                            documentSnapshot['name'],
                                            style: TextStyle(fontSize: 10),
                                            textAlign: TextAlign.center,
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),);
                          }
                        );
                        //   GridView.builder(
                        //   itemCount: snapshot.data.docs.length,
                        //   gridDelegate:
                        //   const SliverGridDelegateWithFixedCrossAxisCount(
                        //       crossAxisCount: 3,
                        //       crossAxisSpacing: 10.0,
                        //       mainAxisSpacing: 10.0),
                        //   itemBuilder: (BuildContext context, int index) {
                        //     QueryDocumentSnapshot<dynamic>
                        //     documentSnapshot =
                        //     snapshot.data?.docs[index];
                        //     return Container(
                        //       height: size.height / 3,
                        //       width: size.width / 5,
                        //       child: GestureDetector(
                        //         onTap: () {
                        //           Navigator.push(
                        //             context,
                        //             MaterialPageRoute(
                        //                 builder: (context) =>
                        //                     ChildCategory(documentId: DocID)),
                        //           );
                        //           print("DOCID: $DocID}");
                        //         },
                        //         child: Column(
                        //           mainAxisSize: MainAxisSize.min,
                        //           children: [
                        //             Container(
                        //               height: size.height / 10,
                        //               width: size.height / 10,
                        //               decoration: BoxDecoration(
                        //                   borderRadius:
                        //                   BorderRadius.circular(100.0),
                        //                   boxShadow: const [
                        //                     BoxShadow(
                        //                         color: Color.fromARGB(
                        //                             100, 0, 0, 0),
                        //                         blurRadius: 5.0,
                        //                         offset: Offset(5.0, 5.0))
                        //                   ],
                        //                   border: Border.all(
                        //                       width: 2.0,
                        //                       style: BorderStyle.solid,
                        //                       color: const Color.fromARGB(
                        //                           255, 0, 0, 0)),
                        //                   image: DecorationImage(
                        //                       fit: BoxFit.cover,
                        //                       image: NetworkImage(
                        //                           documentSnapshot[
                        //                           'image']))),
                        //             ),
                        //             Padding(
                        //               padding: const EdgeInsets.all(4.0),
                        //               child: Text(
                        //                 documentSnapshot['name'],
                        //                 style: const TextStyle(
                        //                     fontWeight: FontWeight.w500),
                        //               ),
                        //             )
                        //           ],
                        //         ),
                        //       ),
                        //     );
                        //     // Image.network(categoryImageList[index]);
                        //   },
                        // );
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
