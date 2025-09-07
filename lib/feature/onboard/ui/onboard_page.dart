import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_social_app/config/routes.dart';
import 'package:moonlight_social_app/feature/onboard/cubit/onboard_cubit.dart';
import 'package:moonlight_social_app/feature/onboard/cubit/onboard_state.dart';
import 'package:moonlight_social_app/shared/utils/constant/app_colors.dart';
import 'package:moonlight_social_app/shared/utils/constant/size_utils.dart';
import 'package:moonlight_social_app/widget/atom/spacer.dart';
import 'package:moonlight_social_app/widget/text_field/input_text_field_default.dart';

class OnBoardPage extends StatefulWidget {
  const OnBoardPage({super.key});

  @override
  State<OnBoardPage> createState() => _OnBoardPageState();
}

class _OnBoardPageState extends State<OnBoardPage> {
  TextEditingController firstName = TextEditingController();
  TextEditingController lastName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnBoardCubit, OnBoardState>(
      builder: (context, state) {
        return Scaffold(
          body: Container(
            color: AppColors.background,
            child: Stack(
              children: [
                Positioned(
                  top: -200,
                  left: -120,
                  child: Container(
                    height: 400,
                    width: 400,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withOpacity(0.4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 2,
                          offset:
                              const Offset(0, 2), // changes position of shadow
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: -80,
                  left: -200,
                  child: Container(
                    height: 350,
                    width: 350,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withOpacity(0.4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 2,
                          offset:
                              const Offset(0, 2), // changes position of shadow
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 50,
                  left: MediaQuery.of(context).size.width / 3.3,
                  child: Text(
                    "www.moonlight.com",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
                ListView(
                  children: [
                    spaceHeight(height: SizeUtils.baseWidthHeight160),
                    Text(
                      "Welcome Onboard",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondary,
                      ),
                    ),
                    spaceHeight(height: SizeUtils.baseWidthHeight16),
                    Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: SizeUtils.basePaddingMargin64),
                      child: Text(
                        'Lets help you to find your perfect partner',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.montserrat(
                          fontSize: 18,
                          fontWeight: FontWeight.w300,
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                    spaceHeight(height: SizeUtils.baseWidthHeight20),
                    InputTextFieldDefault(
                      margin: const EdgeInsets.symmetric(
                          horizontal: SizeUtils.basePaddingMargin30,
                          vertical: SizeUtils.basePaddingMargin8),
                      hint: "Enter your first name",
                      inputType: TextInputType.text,
                      height: SizeUtils.baseWidthHeight44,
                      hintFontSize: SizeUtils.baseWidthHeight14,
                      controller: firstName,
                      filled: true,
                      fillColor: Colors.white,
                      onChanged: (String value) {},
                      onEditComplete: () {
                        FocusScope.of(context).unfocus();
                      },
                      inputFormatter: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9./_, -]'),
                        ),
                      ],
                    ),
                    InputTextFieldDefault(
                      margin: const EdgeInsets.symmetric(
                        horizontal: SizeUtils.basePaddingMargin30,
                        vertical: SizeUtils.basePaddingMargin8,
                      ),
                      hint: "Enter your last name",
                      inputType: TextInputType.text,
                      height: SizeUtils.baseWidthHeight44,
                      hintFontSize: SizeUtils.baseWidthHeight14,
                      controller: lastName,
                      filled: true,
                      fillColor: Colors.white,
                      onChanged: (String value) {},
                      onEditComplete: () {
                        FocusScope.of(context).unfocus();
                      },
                      inputFormatter: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9./_, -]'),
                        ),
                      ],
                    ),
                    InputTextFieldDefault(
                      margin: const EdgeInsets.symmetric(
                        horizontal: SizeUtils.basePaddingMargin30,
                        vertical: SizeUtils.basePaddingMargin8,
                      ),
                      hint: "Enter your email address",
                      inputType: TextInputType.text,
                      height: SizeUtils.baseWidthHeight44,
                      hintFontSize: SizeUtils.baseWidthHeight14,
                      controller: email,
                      filled: true,
                      fillColor: Colors.white,
                      onChanged: (String value) {},
                      onEditComplete: () {
                        FocusScope.of(context).unfocus();
                      },
                      inputFormatter: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9./_, -]'),
                        ),
                      ],
                    ),
                    InputTextFieldDefault(
                      margin: const EdgeInsets.symmetric(
                          horizontal: SizeUtils.basePaddingMargin30,
                          vertical: SizeUtils.basePaddingMargin8),
                      hint: "Enter your phone number",
                      inputType: TextInputType.text,
                      height: SizeUtils.baseWidthHeight44,
                      hintFontSize: SizeUtils.baseWidthHeight14,
                      controller: phone,
                      filled: true,
                      fillColor: Colors.white,
                      onChanged: (String value) {},
                      onEditComplete: () {
                        FocusScope.of(context).unfocus();
                      },
                      inputFormatter: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9./_, -]'),
                        ),
                      ],
                    ),
                    spaceHeight(height: SizeUtils.basePaddingMargin24),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, Routes.finder);
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.width / 3.2),
                        padding:
                            const EdgeInsets.all(SizeUtils.basePaddingMargin8),
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.secondary,
                            width: 2,
                          ),
                        ),
                        child: Text(
                          "Register",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.montserrat(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
