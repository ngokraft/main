import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ngokraft/pages/login/theme_colors.dart';
import 'package:ngokraft/pages/login/verification.dart';
import 'package:shimmer/shimmer.dart';
import 'font_size.dart';
import 'main_button.dart';

class PhoneVerify extends StatefulWidget {
  const PhoneVerify({Key? key}) : super(key: key);

  @override
  _PhoneVerifyState createState() => _PhoneVerifyState();
}

class _PhoneVerifyState extends State<PhoneVerify> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 40, 30, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Shimmer.fromColors(
                      baseColor: const Color(0xFFF6F3DE),
                      highlightColor: Colors.black,
                      child: Text(
                        "NGOKraft",
                        style: GoogleFonts.poppins(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 7),
                      child: Text(
                        "Enter your Phone Number to continue",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          shadows: <Shadow>[
                            const Shadow(
                              offset: Offset(2, 2),
                              blurRadius: 50.0,
                              color: Colors.black,
                            )],
                          fontSize: FontSize.medium,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 70),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          ///Email Input Field
                          TextFormField(
                            controller: _phoneController,
                            validator: (value) {
                              if (_phoneController.text.isEmpty) {
                                return "This field can't be empty";
                              }
                              else if(!RegExp(r"^(?:[+0]9)?[0-9]{10}$").hasMatch(value!)){
                                return "Please enter valid Phone Number";
                              }
                              return null;
                            },
                            style: GoogleFonts.poppins(
                              color: ThemeColors.whiteTextColor,
                            ),
                            keyboardType: TextInputType.phone,
                            cursorColor: ThemeColors.primaryColor,
                            decoration: InputDecoration(
                              fillColor: ThemeColors.textFieldBgColor,
                              filled: true,
                              hintText: "Phone Number",
                              prefixIcon: const Icon(Icons.phone),
                              prefixIconColor: Colors.white.withOpacity(0.5),
                              hintStyle: GoogleFonts.poppins(
                                color: ThemeColors.textFieldHintColor,
                                fontSize: FontSize.medium,
                                fontWeight: FontWeight.w400,
                              ),
                              border: const OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.all(Radius.circular(18)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const SizedBox(height: 70),
                          MainButton(
                            text: 'Next',
                            onTap: () {
                              if(_formKey.currentState!.validate()==true){
                                Get.to(() => Verification(name: _phoneController, number: _phoneController,));
                              }
                            },
                          ),
                        ],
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
}
