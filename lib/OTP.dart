import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:service_provider/HomeScreen.dart';

class OTPScreen extends StatefulWidget {
  final String phone;
  final bool ScreenCheck;
  final String fullName;

  OTPScreen(
    this.phone,
    this.ScreenCheck,
    this.fullName,
  );
  @override
  _OTPScreenState createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  // CollectionReference users = FirebaseFirestore.instance.collection("users");
  String _verificationCode;
  final _pinPutController = TextEditingController();
  final _pinPutFocusNode = FocusNode();
  String uid;

  Timer _timer;
  int _start = 70;

  void startTimer() {
    const oneSec = const Duration(seconds: 1);
    _timer = new Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_start == 0) {
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("_verificationCode$_verificationCode");
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(
          fontSize: 20,
          color: Color.fromARGB(255, 3, 73, 135),
          fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueAccent),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: Color.fromARGB(255, 4, 36, 66)),
      borderRadius: BorderRadius.circular(8),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration.copyWith(
        color: Color.fromARGB(255, 202, 202, 134),
      ),
    );

    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'OTP Verification',
            style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          elevation: 0,
          backgroundColor: Colors.blue,
        ),
        body: Column(children: [
          Container(
            margin: EdgeInsets.only(
              top: 40,
              bottom: 20,
            ),
            child: Center(
              child: Text(
                'Verify ${widget.phone}',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                  child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Pinput(
                  length: 6,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                  submittedPinTheme: submittedPinTheme,
                  pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                  showCursor: true,
                  focusNode: _pinPutFocusNode,
                  controller: _pinPutController,
                  pinAnimationType: PinAnimationType.rotation,
                  onCompleted: (pin) async {
                    try {
                      await FirebaseAuth.instance
                          .signInWithCredential(PhoneAuthProvider.credential(
                              verificationId: _verificationCode, smsCode: pin))
                          .then((value) async {
                        if (value.user != null) {
                          Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => HomePage()),
                              (route) => false);

                          if (widget.ScreenCheck == true) {
                            var uid = FirebaseAuth.instance.currentUser.uid;

                            await FirebaseFirestore.instance
                                .collection('users')
                                .doc(uid)
                                .set({
                              'FullName': widget.fullName,
                              'phone': widget.phone
                            });
                          }
                        }
                      });
                    } catch (e) {
                      FocusScope.of(context).unfocus();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Invalid OTP"),
                          duration: Duration(seconds: 60),
                        ),
                      );
                    }
                  },
                ),
              )),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            "Didn't recieve Code? ",
            style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
                color: Colors.black),
          ),
          SizedBox(
            height: 20,
          ),
          _start == 0
              ? TextButton(
                  onPressed: () {
                    _verifyPhone();
                  },
                  child: Text(
                    "Resent OTP",
                    style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue),
                  ))
              : Text(
                  "Resend after $_start sec",
                  style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue),
                ),
          SizedBox(
            height: 20,
          ),
          Center(
              child: Padding(
            padding: EdgeInsets.only(left: 15, right: 15),
            child: Container(
                child: Text(
              '''Enter 6 Digit Code Send to given number. Make sure Internet connection is not disabled''',
              maxLines: 70,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            )),
          ))
        ]),
      ),
    );
  }

  _verifyPhone() async {
    print("called");
    await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: '${widget.phone}',
        verificationCompleted: (PhoneAuthCredential credential) async {
          await FirebaseAuth.instance
              .signInWithCredential(credential)
              .then((value) async {
            if (value.user != null) {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                  (route) => false);
            }
          });
        },
        verificationFailed: (FirebaseAuthException e) {
          print(e.message);
          // Fluttertoast.showToast(msg: '${e.message}');
        },
        codeSent: (String verificationID, int resendToken) {
          if (mounted) {
            setState(() {
              _verificationCode = verificationID;
            });
          }
        },
        codeAutoRetrievalTimeout: (String verficationID) {
          setState(() {
            _verificationCode = verficationID;
          });
        },
        timeout: Duration(seconds: 60));
  }

  @override
  void initState() {
    super.initState();
    _verifyPhone();
    startTimer();
  }
}
