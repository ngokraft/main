import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:ngokraft/pages/Home/HomeScreen.dart';
import 'package:ngokraft/pages/login/phoneVerify.dart';
import 'package:ngokraft/pages/login/signup_page.dart';
import 'package:ngokraft/pages/login/theme_colors.dart';
import 'package:ngokraft/routes/bottomNav.dart';
import 'package:shimmer/shimmer.dart';
import '../../../blocs/internet_bloc.dart';
import '../emailVerify.dart';
import '../font_size.dart';
import '../main_button.dart';
import 'loginViaPhone.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<InternetBloc, InternetState>(
      listener: (context, state) {
        if (state is InternetGainedState) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Container(
                height: 40,
                width: 50,
                decoration: BoxDecoration(color: Colors.green,borderRadius: BorderRadius.circular(30),image: DecorationImage(image: AssetImage("assets/vecteezy_tropical-green-leaf-pattern-background_8475683_965.png"),fit: BoxFit.cover)),
                child: Center(
                    child: Text("Connected!!!",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFF6F3DE))))),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.transparent,
          ));
        } else if (state is InternetLostState) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Container(
                height: 40,
                width: 50,
                decoration: BoxDecoration(color: Colors.redAccent,borderRadius: BorderRadius.circular(30)),
                child: Center(
                    child: Text("Disconnected!!!",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFF6F3DE))))),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.transparent,
          ));
        } else {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text("Loading")));
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: safearea(context),
      ),
    );
  }

  // Includes Everything present inside the login page
  SafeArea safearea(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Stack(
          children: [
            ///Lottie Animation
            lottieanimation(),
            SingleChildScrollView(
              physics: BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics()),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(30, 40, 30, 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ngokrafttext(),
                        logintoyouraccountText(),
                        const SizedBox(height: 70),
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              ///Email Input Field
                              emailVerifyFormField(),
                              const SizedBox(height: 16),

                              ///Password Input Field
                              passwordVerifyFormField(),

                              ///Forget Password Button
                              forgetPassword(context),
                              const SizedBox(height: 15),

                              ///Login Button
                              loginButton(),
                              const SizedBox(height: 10),

                              ///Login With Google
                              loginWithGoogle(),
                              SizedBox(
                                height: 10,
                              ),
                              loginWithPhone(),
                            ],
                          ),
                        ),
                        dontHaveAccountText(context)
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //contains Signup Text Button
  Padding dontHaveAccountText(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 300.w,
            child: Align(
               alignment: Alignment.center,
              child: Text(
                "This App is a prototype, you can login with the detailes mentioned above",
                style: GoogleFonts.poppins(
                  color: ThemeColors.whiteTextColor,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          // signUpButton(context),
        ],
      ),
    );
  }

  //TODO: backend needed signup Form Page will open
  GestureDetector signUpButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SignUpPage(),
        ),
      ),
      child: Text(
        "Sign Up",
        style: GoogleFonts.poppins(
          color: ThemeColors.primaryColor,
          fontSize: FontSize.medium,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  //TODO: no backend(event)
  MainButton loginWithGoogle() {
    return MainButton(
      text: 'Login with Google',
      backgroundColor: ThemeColors.whiteTextColor,
      textColor: ThemeColors.scaffoldBgColor,
      iconPath: "assets/google.png",
      onTap: () {},
    );
  }

  MainButton loginWithPhone() {
    return MainButton(
      text: 'Login As Guest',
      backgroundColor: Colors.pinkAccent.withOpacity(1),
      textColor: ThemeColors.scaffoldBgColor,
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder:(context) => NavBar(),));
        // Navigator.push(context,MaterialPageRoute(builder:(context) => loginViaPhone()));
      },
    );
  }

  //TODO: no backend(event)
  MainButton loginButton() {
    return MainButton(
      text: 'Login',
      onTap: () {
        if (_formKey.currentState!.validate()) {
          Get.to(() => NavBar());
        }
      },
    );
  }

  //Responsiveness Completed
  //TODO: Backend Needed Forget Password Button(Event)
  //TODO Backend Needed Reset Via Email(Event)
  //TODO: Backend Needed Reset Via Phone Number(Even
  Align forgetPassword(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding:
            EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.001),
        child: InkWell(
          onTap: () {
            showModalBottomSheet<dynamic>(
                isScrollControlled: false,
                backgroundColor: Colors.transparent,
                barrierColor: Colors.black.withOpacity(0.8),
                context: context,
                builder: (context) => Container(
                      height: 220,
                      decoration: BoxDecoration(
                          color: const Color(0xFFF6F3DE),
                          borderRadius: BorderRadius.circular(25)),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.width * 0.04),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Reset Via",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontSize:
                                      MediaQuery.of(context).size.height * 0.03,
                                  color: Colors.black),
                            ),
                            Text(
                              "Select one of the options given below to reset your password.",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.015,
                                  color: Colors.black),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal:
                                      MediaQuery.of(context).size.width * 0.09),
                              child: GestureDetector(
                                onTap: () {
                                  Get.to(() => const EmailVerify());
                                },
                                child: Container(
                                  height: MediaQuery.of(context).size.height *
                                      0.065,
                                  decoration: BoxDecoration(
                                      color: Colors.pink,
                                      borderRadius: BorderRadius.circular(15)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Email",
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal:
                                      MediaQuery.of(context).size.width * 0.09),
                              child: GestureDetector(
                                onTap: () {
                                  Get.to(() => const PhoneVerify());
                                },
                                child: Container(
                                  height: MediaQuery.of(context).size.height *
                                      0.065,
                                  decoration: BoxDecoration(
                                      color: Colors.pink,
                                      borderRadius: BorderRadius.circular(15)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Phone Number",
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ));
          },
          child: Text(
            "Forgot password?",
            style: GoogleFonts.poppins(
              color: Colors.blue,
              fontSize: FontSize.medium,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ),
    );
  }

  //Responsiveness Completed
  //TODO: Backend Needed Password Form Field(Event)
  SizedBox passwordVerifyFormField() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.1,
      child: TextFormField(
        controller: _passwordController,
        validator: (value) {
          if (_passwordController.text.isEmpty) {
            return "This field can't be empty";
          } else if (!RegExp(r"(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)")
              .hasMatch(value!)) {
            return "Capital, small letter, number & Special";
          }
          return null;
        },
        obscureText: true,
        style: GoogleFonts.poppins(
          color: ThemeColors.whiteTextColor,
        ),
        keyboardType: TextInputType.visiblePassword,
        cursorColor: ThemeColors.primaryColor,
        decoration: InputDecoration(
          fillColor: ThemeColors.textFieldBgColor,
          filled: true,
          hintText: "Kraft@123",
          hintStyle: GoogleFonts.poppins(
            color: ThemeColors.textFieldHintColor,
            fontSize: MediaQuery.of(context).size.height * 0.018,
            fontWeight: FontWeight.w400,
          ),
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),
      ),
    );
  }

  //Responsiveness Completed
  //TODO: Backend Needed Email Form Field(Event)
  SizedBox emailVerifyFormField() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.1,
      child: TextFormField(
        controller: _emailController,
        validator: (value) {
          if (_emailController.text.isEmpty) {
            return "This field can't be empty";
          } else if (!RegExp(
                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
              .hasMatch(value!)) {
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
          hintText: "ngokraft@gmail.com",
          prefixIcon: Icon(
            Icons.alternate_email_rounded,
            size: MediaQuery.of(context).size.height * 0.027,
          ),
          prefixIconColor: Colors.white.withOpacity(0.5),
          hintStyle: GoogleFonts.poppins(
            color: ThemeColors.textFieldHintColor,
            fontSize: MediaQuery.of(context).size.height * 0.018,
            fontWeight: FontWeight.w400,
          ),
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),
      ),
    );
  }

  //Login To your Account Text
  //Responsiveness Completed
  //no backend needed
  SizedBox logintoyouraccountText() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.07,
      width: MediaQuery.of(context).size.width * 0.6,
      child: Padding(
        padding:
            EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.01),
        child: Text(
          "Login to your account.",
          style: GoogleFonts.poppins(
            color: Colors.white,
            shadows: <Shadow>[
              const Shadow(
                offset: Offset(2, 2),
                blurRadius: 50.0,
                color: Colors.black,
              )
            ],
            fontSize: MediaQuery.of(context).size.height * 0.02,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  //NGOKraft text
  //Responsiveness Completed
  //no backend needed
  SizedBox ngokrafttext() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.7,
      height: MediaQuery.of(context).size.height * 0.1,
      child: Shimmer.fromColors(
        baseColor: const Color(0xFFF6F3DE),
        highlightColor: Colors.black,
        child: Text(
          "NGOKraft",
          style: GoogleFonts.poppins(
            fontSize: MediaQuery.of(context).size.height * 0.046,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  //Background Animation Login Page
  //Responsiveness completed
  //No backend Needed, animation needed to be hardCoded.
  Positioned lottieanimation() {
    return Positioned(
      right: MediaQuery.of(context).size.width * 0.8,
      bottom: MediaQuery.of(context).size.height * 0.24,
      child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.75,
          width: MediaQuery.of(context).size.width * 0.29,
          child:
              Lottie.asset("assets/137560-sea-walk.json", fit: BoxFit.cover)),
    );
  }
}
