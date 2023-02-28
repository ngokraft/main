import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:ngokraft/pages/login/theme_colors.dart';
import 'package:shimmer/shimmer.dart';

import 'SignupController.dart';
import 'font_size.dart';
import 'main_button.dart';


class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  int _sliding = 0;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _panController = TextEditingController();
  bool obscureText = true;

 bool loadingNext = false;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(children: [
            Positioned(top: 180, child: Lottie.asset("assets/69623-leaf.json")),
            Positioned(
              bottom: 300,
              child: SizedBox(
                  height: 400,
                  child: Lottie.asset("assets/132715-leaf.json",
                      fit: BoxFit.cover)),
            ),
            Positioned(
              bottom: 610,
              left: 240,
              child: SizedBox(
                width: 140,
                child: loadingNext ?
                Lottie.asset("assets/97952-loading-animation-blue.json") : const Text(""),
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Be The Part of",
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: FontSize.xxLarge,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Shimmer.fromColors(
                        baseColor: const Color(0xFFF6F3DE),
                        highlightColor: Colors.black,
                        child: Text("NGOKraft",style: GoogleFonts.poppins(fontWeight: FontWeight.bold,fontSize: 32),)),
                    Padding(
                      padding: const EdgeInsets.only(top: 7),
                      child: Text(
                        "Please fill the form to continue.",
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: FontSize.medium,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          ///Name Input Field
                          Column(
                            children: [
                              if(_sliding==2 ||_sliding==3)...[
                                TextFormField(
                                  controller: _nameController,
                                  validator: (value) {
                                    if (_nameController.text.isEmpty) {
                                      return "This field can't be empty";
                                    }
                                    return null;
                                  },

                                  maxLength: 25,
                                  style: GoogleFonts.poppins(
                                    color: ThemeColors.whiteTextColor,
                                  ),
                                  inputFormatters: [
                                    FilteringTextInputFormatter(RegExp("[0-9a-zA-Z]"), allow: true)
                                  ],
                                  keyboardType: TextInputType.name,
                                  cursorColor: ThemeColors.primaryColor,
                                  decoration: InputDecoration(
                                    fillColor: ThemeColors.textFieldBgColor,
                                    filled: true,
                                    hintText: "Full name",
                                    hintStyle: GoogleFonts.poppins(
                                      color: ThemeColors.textFieldHintColor,
                                      fontSize: FontSize.medium,
                                      fontWeight: FontWeight.w400,
                                    ),

                                    border: const OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(18)),
                                    ),
                                  ),
                                ),
                              ]
                              else if(_sliding == 0)...[
                                TextFormField(
                                  controller: _nameController,
                                  validator: (value) {
                                    if (_nameController.text.isEmpty) {
                                      return "This field can't be empty";
                                    }
                                    return null;
                                  },
                                  style: GoogleFonts.poppins(
                                    color: ThemeColors.whiteTextColor,
                                  ),
                                  inputFormatters: [
                                    FilteringTextInputFormatter(RegExp("[0-9a-zA-Z]"), allow: true)
                                  ],
                                  keyboardType: TextInputType.name,
                                  cursorColor: ThemeColors.primaryColor,
                                  decoration: InputDecoration(
                                    fillColor: ThemeColors.textFieldBgColor,
                                    filled: true,
                                    hintText: "Organisation PAN name",
                                    hintStyle: GoogleFonts.poppins(
                                      color: ThemeColors.textFieldHintColor,
                                      fontSize: FontSize.medium,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: const OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(18)),
                                    ),
                                  ),
                                ),
                              ]
                              else...[
                                  TextFormField(
                                    controller: _nameController,
                                    validator: (value) {
                                      if (_nameController.text.isEmpty) {
                                        return "This field can't be empty";
                                      }
                                      return null;
                                    },
                                    style: GoogleFonts.poppins(
                                      color: ThemeColors.whiteTextColor,
                                    ),
                                    keyboardType: TextInputType.name,
                                    cursorColor: ThemeColors.primaryColor,
                                    decoration: InputDecoration(
                                      fillColor: ThemeColors.textFieldBgColor,
                                      filled: true,
                                      hintText: "NGO PAN name",
                                      hintStyle: GoogleFonts.poppins(
                                        color: ThemeColors.textFieldHintColor,
                                        fontSize: FontSize.medium,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      border: const OutlineInputBorder(
                                        borderSide: BorderSide.none,
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(18)),
                                      ),
                                    ),
                                  ),
                                ]
                            ],
                          ),
                          const SizedBox(height: 16),

                          fxCupertinoSlidingWidget(),
                          const SizedBox(height: 16,),
                          ///E-mail Input Field
                          Column(
                            children: [
                             if(_sliding == 2 || _sliding==3)...[
                               TextFormField(
                                 controller: _emailController,
                                 validator: (value) {
                                   if (_emailController.text.isEmpty) {
                                     return "This field can't be empty";
                                   }
                                   else if(!RegExp(r"^[a-zA-Z\d.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z\d]+\.[a-zA-Z]+").hasMatch(value!)){
                                     return "Please enter valid Email";
                                   }
                                 },
                                 style: GoogleFonts.poppins(
                                   color: ThemeColors.whiteTextColor,
                                 ),
                                 cursorColor: ThemeColors.primaryColor,
                                 keyboardType: TextInputType.emailAddress,
                                 decoration: InputDecoration(
                                   prefixIcon: const Icon(Icons.alternate_email_outlined),
                                   fillColor: ThemeColors.textFieldBgColor,
                                   filled: true,
                                   hintText: "E-mail",
                                   hintStyle: GoogleFonts.poppins(
                                     color: ThemeColors.textFieldHintColor,
                                     fontSize: FontSize.medium,
                                     fontWeight: FontWeight.w400,
                                   ),
                                   border: const OutlineInputBorder(
                                     borderSide: BorderSide.none,
                                     borderRadius:
                                     BorderRadius.all(Radius.circular(18)),
                                   ),
                                 ),
                               ),
                             ]
                              else...[
                               TextFormField(
                                 controller: _emailController,
                                 validator: (value) {
                                   if (_emailController.text.isEmpty) {
                                     return "This field can't be empty";
                                   }
                                   else if(!RegExp(r'^[a-zA-Z\d]+@[a-zA-Z\d]+\.(com|org|in)$').hasMatch(value!)){
                                     return "Enter Valid Email Address";
                                   }
                                   return null;
                                 },
                                 style: GoogleFonts.poppins(
                                   color: ThemeColors.whiteTextColor,
                                 ),
                                 cursorColor: ThemeColors.primaryColor,
                                 keyboardType: TextInputType.emailAddress,
                                 decoration: InputDecoration(
                                   prefixIcon: const Icon(Icons.alternate_email_outlined),
                                   fillColor: ThemeColors.textFieldBgColor,
                                   filled: true,
                                   hintText: "Organisation E-mail",
                                   hintStyle: GoogleFonts.poppins(
                                     color: ThemeColors.textFieldHintColor,
                                     fontSize: FontSize.medium,
                                     fontWeight: FontWeight.w400,
                                   ),
                                   border: const OutlineInputBorder(
                                     borderSide: BorderSide.none,
                                     borderRadius:
                                     BorderRadius.all(Radius.circular(18)),
                                   ),
                                 ),
                               ),
                             ]
                            ],
                          ),
                          const SizedBox(height: 16),
                          ///Phone Input Field
                          Column(
                            children: [
                              if(_sliding==2 ||_sliding==3)...[
                                TextFormField(
                                  controller: _phoneController,
                                  validator: (value) {
                                    if (_phoneController.text.isEmpty) {
                                      return "This field can't be empty";
                                    }
                                    else if(!RegExp(r"^(?:[+0]9)?\d{10}$").hasMatch(value!)){
                                      return "Please enter valid Phone Number";
                                    }
                                    return null;
                                  },
                                  style: GoogleFonts.poppins(
                                    color: ThemeColors.whiteTextColor,
                                  ),
                                  cursorColor: ThemeColors.primaryColor,
                                  keyboardType: TextInputType.phone,
                                  decoration: InputDecoration(
                                    fillColor: ThemeColors.textFieldBgColor,
                                    filled: true,
                                    hintText: "Phone number",
                                    hintStyle: GoogleFonts.poppins(
                                      color: ThemeColors.textFieldHintColor,
                                      fontSize: FontSize.medium,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: const OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(18)),
                                    ),
                                  ),
                                ),
                              ]
                              else...[
                                TextFormField(
                                  controller: _phoneController,
                                  validator: (value) {
                                    if (_phoneController.text.isEmpty) {
                                      return "This field can't be empty";
                                    }
                                    else if(!RegExp(r"^(?:[+0]9)?\d{10}$").hasMatch(value!)){
                                      return "Please enter valid Phone Number";
                                    }
                                    return null;
                                  },
                                  style: GoogleFonts.poppins(
                                    color: ThemeColors.whiteTextColor,
                                  ),
                                  cursorColor: ThemeColors.primaryColor,
                                  keyboardType: TextInputType.phone,
                                  decoration: InputDecoration(
                                    fillColor: ThemeColors.textFieldBgColor,
                                    filled: true,
                                    hintText: "Contact Phone number",
                                    hintStyle: GoogleFonts.poppins(
                                      color: ThemeColors.textFieldHintColor,
                                      fontSize: FontSize.medium,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: const OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(18)),
                                    ),
                                  ),
                                ),
                              ]
                            ],
                          ),
                          const SizedBox(height: 16),
                          Column(
                            children: [
                              if(_sliding == 0||_sliding==1 )...[
                                TextFormField(
                                  controller: _panController,
                                  validator: (value) {
                                    if (_panController.text.isEmpty) {
                                      return "This field can't be empty";
                                    }
                                    else if(!RegExp("^[A-Z]{5}\\d{4}[A-Z]\$").hasMatch(value!)){
                                      return "Invalid PAN number";
                                    }
                                    return null;
                                  },
                                  style: GoogleFonts.poppins(
                                    color: ThemeColors.whiteTextColor,
                                  ),
                                  cursorColor: ThemeColors.primaryColor,
                                  keyboardType: TextInputType.text,
                                  decoration: InputDecoration(
                                    fillColor: ThemeColors.textFieldBgColor,
                                    filled: true,
                                    hintText: "Organisaton PAN Number",
                                    hintStyle: GoogleFonts.poppins(
                                      color: ThemeColors.textFieldHintColor,
                                      fontSize: FontSize.medium,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: const OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(18)),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16,),
                              ]
                            ],
                          ),
                          ///Password Input Field
                          TextFormField(
                            controller: _passwordController,
                            validator: (value) {
                              if (_passwordController.text.isEmpty) {
                                return "This field can't be empty";
                              }
                              else if(!RegExp(r"(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)").hasMatch(value!)){
                                return "Capital, small letter, number & Special";
                              }
                              return null;
                            },
                            style: GoogleFonts.poppins(
                              color: ThemeColors.whiteTextColor,
                            ),
                            keyboardType: TextInputType.visiblePassword,
                            cursorColor: ThemeColors.primaryColor,
                            obscureText: obscureText,
                            decoration: InputDecoration(
                              suffixIcon: GestureDetector(
                                  onTap: (){
                                    setState(() {
                                      obscureText = !obscureText;
                                    });
                                  },
                                  child: obscureText ? const Icon(Icons.visibility_off_rounded,color: Colors.grey,): const Icon(Icons.visibility,color: Colors.grey,)),
                              fillColor: ThemeColors.textFieldBgColor,
                              filled: true,
                              hintText: "Password",
                              hintStyle: GoogleFonts.poppins(
                                color: ThemeColors.textFieldHintColor,
                                fontSize: FontSize.medium,
                                fontWeight: FontWeight.w400,
                              ),
                              border: const OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(18)),
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),
                          Column(
                            children:[
                              if(_sliding == 2 || _sliding == 3)...[
                                MainButton(
                                  text: 'Sign Up',
                                  onTap: () {
                                    if(_formKey.currentState!.validate()){
                                      SignUpController.instance.registerUser(controller.userEmail.text.trim(), controller.password.text.trim());

                                    }

                                  },
                                )
                              ]
                              else...[
                                MainButton(
                                  text: 'Next',
                                  onTap: () {
                                    if(_formKey.currentState!.validate()==true){
                                      setState(() {
                                        loadingNext = true;
                                      });
                                    }

                                  },
                                )
                              ]

                      ]
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }


  CupertinoSlidingSegmentedControl<int> fxCupertinoSlidingWidget() {
    return CupertinoSlidingSegmentedControl(
      backgroundColor: const Color(0xFF23262B),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      thumbColor: Colors.pink.withOpacity(0.6),
      children: {
        0: Text(
          "Organisation",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 9),
        ),
        1: Text(
          "NGO",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11),
        ),
        2: Text(
          "Student",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11),
        ),
        3: Text(
          "Citizen",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11),
        )
      },
      groupValue: _sliding,
      onValueChanged: (int? newValue) {
        setState(() {
          _sliding = newValue!;
        });
      },
    );
  }
}
