import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ngokraft/pages/login/theme_colors.dart';
import 'package:ngokraft/pages/login/verification.dart';
import 'package:shimmer/shimmer.dart';
import 'font_size.dart';
import 'main_button.dart';

class EmailVerify extends StatefulWidget {
  const EmailVerify({Key? key}) : super(key: key);

  @override
  _EmailVerifyState createState() => _EmailVerifyState();
}

class _EmailVerifyState extends State<EmailVerify> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  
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
                        "Enter your Email to continue",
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
                            keyboardType: TextInputType.emailAddress,
                            cursorColor: ThemeColors.primaryColor,
                            decoration: InputDecoration(
                              fillColor: ThemeColors.textFieldBgColor,
                              filled: true,
                              hintText: "E-mail",
                              prefixIcon: const Icon(Icons.alternate_email_rounded),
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
                                  Get.to(() => Verification(name: _emailController, number: _emailController,));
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
