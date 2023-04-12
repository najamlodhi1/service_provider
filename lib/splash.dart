import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:flutter_signin_button/flutter_signin_button.dart';
import 'package:service_provider/HomeScreen.dart';
import 'package:service_provider/register.dart';

import 'package:flutter/material.dart' hide ModalBottomSheetRoute;

import 'OTP.dart';

class LoginDemo extends StatefulWidget {
  @override
  _LoginDemoState createState() => _LoginDemoState();
}

class _LoginDemoState extends State<LoginDemo> {
  final _formKey = GlobalKey<FormState>();
  String countrycode;
  String code;
  String phoneNumber = "";
  List NumberList = [];
  List<String> numbers = [];

  void _onCountryChange(CountryCode countryCode) {
    this.phoneNumber = countryCode.toString();
    print("New Country selected: " + countryCode.toString());
  }

  TextEditingController _controller = TextEditingController();
  TextEditingController _NumberController = TextEditingController();
  QuerySnapshot querySnapshot;
  bool isloading = false;
  CollectionReference _collectionRef =
      FirebaseFirestore.instance.collection('users');

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchEmployeData();
  }

  void _fetchEmployeData() async {
    try {
      querySnapshot = await _collectionRef.get();
      NumberList = querySnapshot.docs.map((doc) => doc.data()).toList();

      List change = [];
      for (var i = 0; i < NumberList.length; i++) {
        numbers.add(NumberList[i]['phone']);
        print('emplName${numbers}');
      }
      setState(() {
        isloading = true;
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    print('NumberList$numbers');
    final phoneField = TextFormField(
        autofocus: false,
        controller: _NumberController,
        keyboardType: TextInputType.number,
        maxLength: 10,
        validator: (value) {
          // String pattern =
          //     r'\+994\s+\([0-9]{2}\)\s+[0-9]{3}\s+[0-9]{2}\s+[0-9]{2}';

          // RegExp regex = new RegExp(pattern);

          if (value.isEmpty) {
            return ("Number is required for login");
          }
          // if (!regex.hasMatch(value)) {
          //   return ("Enter Valid Phone Number");
          // }
          return null;
        },
        onSaved: (value) {
          _NumberController.text = value;
        },
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(
          //prefixIcon: Icon(Icons.phone),
          contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
          hintText: 'Phone Number',
          // prefix: Padding(
          //   padding: EdgeInsets.all(4),
          //   child: Text('+971'),
          // ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ));
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 100),
              child: Center(
                child: Container(
                    width: 100,
                    height: 100,
                    /*decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(50.0)),*/
                    child: Image.asset('assets/logo.png')),
              ),
            ),
            const SizedBox(
              height: 80,
            ),

            Padding(
                padding: const EdgeInsets.all(16.0),
                child: IntlPhoneField(
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(),
                    ),
                  ),
                  initialCountryCode: 'IN',
                  onChanged: (phone) {
                    setState(() {
                      phoneNumber = phone.completeNumber;
                    });
                    print(phone.completeNumber);
                  },
                  onCountryChanged: (country) {
                    print('Country changed to: ' + country.name);
                  },
                )),
            isloading
                ? Center(
                    child: ElevatedButton(
                    onPressed: () {
                      if (phoneNumber != null) {
                        print("object${phoneNumber}");
                        if (numbers.contains(phoneNumber.toString())) {
                          print("inside${phoneNumber}");
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  OTPScreen(phoneNumber, false, null)));
                        } else {
                          print("ELSE");
                          Fluttertoast.showToast(
                              msg: "This Number is Not Registered",
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.CENTER,
                              timeInSecForIosWeb: 1,
                              textColor: Colors.white,
                              fontSize: 16.0);
                        }
                      }
                    },
                    style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all(Color(0xFF1971C2)),
                    ),
                    child: const Text('Continue'),
                  ))
                : const Center(
                    child: CircularProgressIndicator(),
                  ),
            SizedBox(
              height: 20,
            ),
            SignInButton(
              Buttons.Google,
              onPressed: () {},
            ),
            SizedBox(
              height: 20,
            ),
            SignInButton(
              Buttons.Facebook,
              onPressed: () {},
            ),
            SizedBox(
              height: 50,
            ),
            GestureDetector(
                child: Text('New User Create Account'),
                onTap: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => RegisterForm()));
                }),
            // SizedBox(
            //   height: 50,
            // ),
            // GestureDetector(
            //     child: Text('Main Page'),
            //     onTap: () {
            //       Navigator.of(context).push(
            //           MaterialPageRoute(builder: (context) => HomePage()));
            //     })
          ],
        ),
      ),
    );
  }
}
