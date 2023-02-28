import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'dart:async';
import 'colours.dart';
import 'fades.dart';

class Verification extends StatefulWidget {

  final TextEditingController name,number;

  const Verification({Key? key, required this.name, required this.number})
      : super(key: key);

  @override
  _VerificationState createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  bool _isResendAgain = false;
  bool _isVerified = false;
  bool _isLoading = false;
  String _code = '';
  late Timer _timer;
  int _start = 60;
  int _currentIndex = 0;


  void resend() {
    setState(() {
      _isResendAgain = true;
    });

    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (timer) {
      setState(() {
        if (_start == 0) {
          _start = 60;
          _isResendAgain = false;
          timer.cancel();
        } else {
          _start--;
        }
      });
    });
  }


  verify() {
    setState(() {
      _isLoading = true;
    });

    const oneSec = Duration(milliseconds: 2000);
    _timer = Timer.periodic(oneSec, (timer) {
      setState(() {
        _isLoading = false;
        _isVerified = true;
      });
    });
  }

  @override
  void initState() {
    Timer.periodic(const Duration(seconds: 5), (timer) {
      setState(() {
        _currentIndex++;
        if (_currentIndex == 3) _currentIndex = 0;
      });
      widget.name;
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        body: SingleChildScrollView(
          child: Stack(children: [
            Positioned(
              right: 250,
              bottom: 450,
              child: SizedBox(
                  height: 350,
                  width: 100,
                  child: Lottie.asset(
                      "assets/18814-lamp-character-animation (1).json",
                      fit: BoxFit.cover)),
            ),
            Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                height: MediaQuery.of(context).size.height,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 150,
                    ),
                    FadeInDown(
                        duration: const Duration(milliseconds: 500),
                        child: Text(
                          "Verification",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w900, fontSize: 30),
                        )),
                    const SizedBox(
                      height: 20,
                    ),
                    FadeInDown(
                      delay: const Duration(milliseconds: 500),
                      duration: const Duration(milliseconds: 500),
                      child: Text(
                        "Please enter the 6 digit verification code send at : ",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                      ),
                    ),
                    FadeInDown(
                      delay: const Duration(milliseconds: 500),
                      duration: const Duration(milliseconds: 500),
                      child: Text(
                        widget.name.text,
                        textAlign: TextAlign.start,
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 20,color: Colors.white.withOpacity(0.5)),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    // Verification Code Input
                    FadeInDown(
                      delay: const Duration(milliseconds: 600),
                      duration: const Duration(milliseconds: 500),
                      child: OtpTextField(
                        numberOfFields: 6,
                        borderColor: accentPurpleColor,
                        focusedBorderColor: accentPurpleColor,
                        styles: otpTextStyles,
                        showFieldAsBox: false,
                        borderWidth: 4.0,
                        //runs when a code is typed in
                        onCodeChanged: (String code) {
                          //handle validation or checks here if necessary
                        },
                        //runs when every textfield is filled
                        onSubmit: (String verificationCode) {
                          setState(() {
                            _code = verificationCode;
                          });
                        },
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),
                    FadeInDown(
                      delay: const Duration(milliseconds: 700),
                      duration: const Duration(milliseconds: 500),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Didn't recieve the OTP?",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600)),
                          TextButton(
                              onPressed: () {
                                if (_isResendAgain) return;
                                resend();
                              },
                              child: Text(
                                _isResendAgain
                                    ? "Try again in $_start"
                                    : "Resend",
                                style:
                                    const TextStyle(color: Colors.blueAccent),
                              ))
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    FadeInDown(
                      delay: const Duration(milliseconds: 800),
                      duration: const Duration(milliseconds: 500),
                      child: InkWell(
                        onTap: _code.length < 4
                            ? () => {}
                            : () {
                                verify();
                              },
                        child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(19),
                              color: Colors.lightGreen,
                            ),
                            width: MediaQuery.of(context).size.width * 0.8,
                            height: 50,
                            child: _isLoading
                                ? const SizedBox(
                                    width: 0,
                                    height: 0,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        backgroundColor: Colors.black,
                                        strokeWidth: 5,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                : _isVerified
                                    ? const Icon(
                                        Icons.check_circle,
                                        color: Colors.white,
                                        size: 30,
                                      )
                                    : Center(
                                        child: Text("Verify",
                                            style: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w800)),
                                      )),
                      ),
                    ),
                  ],
                )),
          ]),
        ));
  }
}
