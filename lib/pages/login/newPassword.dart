import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ngokraft/pages/login/start_page.dart';
import 'package:ngokraft/pages/login/theme_colors.dart';
import 'package:shimmer/shimmer.dart';
import 'font_size.dart';
import 'main_button.dart';

class newPass extends StatefulWidget {
  const newPass({Key? key}) : super(key: key);

  @override
  _newPassState createState() => _newPassState();
}

class _newPassState extends State<newPass> {

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController1 = TextEditingController();
  final TextEditingController _passwordController2 = TextEditingController();
  bool obscureText = true;

  TextEditingController _phoneController = TextEditingController();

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
                        "Please Enter new Password",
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
                            controller: _passwordController1,
                            validator: (value) {
                              if (_passwordController1.text.isEmpty) {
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
                              fillColor: ThemeColors.textFieldBgColor,
                              filled: true,
                              hintText: "New Password",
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
                          const SizedBox(height: 20,),
                          TextFormField(
                            controller: _passwordController2,
                            validator: (value) {
                              if (_passwordController2.text.isEmpty) {
                                return "This field can't be empty";
                              }
                              else if(_passwordController1.text != _passwordController2.text){
                                return "Password didn\'t match";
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
                              hintText: "Confirm New Password",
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
                          const SizedBox(height: 16),
                          const SizedBox(height: 70),
                          MainButton(
                            text: 'Next',
                            onTap: () {
                              if(_formKey.currentState!.validate()==true){
                                Get.to(() => const StartPage());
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
