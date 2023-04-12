import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import 'OTP.dart';

class RegisterForm extends StatefulWidget {
  @override
  _RegisterFormState createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController fullnameController = TextEditingController();
  bool _agreedToTOS = true;
  String number;
  List NumberList = [];
  List<String> _numbersCheck = [];
  QuerySnapshot querySnapshot;
  bool isloading = false;
  final CollectionReference _collectionRef =
      FirebaseFirestore.instance.collection('users');

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      querySnapshot = await _collectionRef.get();
      NumberList = querySnapshot.docs.map((doc) => doc.data()).toList();

      List change = [];
      for (int i = 0; i < NumberList.length; i++) {
        _numbersCheck.add(NumberList[i]['phone'].toString());
        print('RegitserCheck${_numbersCheck}');
      }
      if (mounted) {
        setState(() {
          print('Setstate');
          isloading = true;
        });
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
            backgroundColor: Colors.white,
            leading: BackButton(color: Colors.black)),
        body: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 50.0),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text("Finish creating account",
                    style:
                        TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextFormField(
                  controller: fullnameController,
                  validator: (text) {
                    if (text == null || text.isEmpty) {
                      return 'Full Name is required';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    labelText: 'Full name',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(),
                    ),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Referral code (optional)',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(),
                    ),
                  ),
                ),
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
                        number = phone.completeNumber;
                      });
                      print(phone.completeNumber);
                    },
                    onCountryChanged: (country) {
                      print('Country changed to: ' + country.name);
                    },
                  )),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Email address (optional)',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Row(
                  children: <Widget>[
                    Checkbox(
                      value: _agreedToTOS,
                      onChanged: (val) {
                        print(val);
                        if (val = null && val) {
                          _agreedToTOS = true;
                        } else {
                          _agreedToTOS = false;
                        }
                        setState(() {});
                      },
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'I like to receive marketing offers and\n promotional communications ',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36.0),
              isloading
                  ? Center(
                      child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState.validate()) {
                          if (number != null &&
                              fullnameController.text != null) {
                            if (_numbersCheck.contains(number.toString())) {
                              print("If");
                              Fluttertoast.showToast(
                                  msg:
                                      "This Number is Already Registered, Please Login",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.CENTER,
                                  timeInSecForIosWeb: 1,
                                  textColor: Colors.white,
                                  fontSize: 16.0);
                            } else {
                              print("object${number}");

                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => OTPScreen(
                                      number, true, fullnameController.text)));
                            }
                          }
                        }
                      },
                      style: ButtonStyle(
                        backgroundColor:
                            MaterialStateProperty.all(Color(0xFF1971C2)),
                      ),
                      child: const Text('Create account'),
                    ))
                  : const Center(
                      child: CircularProgressIndicator(),
                    )
            ],
          ),
        ));
  }
}
