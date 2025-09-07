import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_social_app/config/routes.dart';
import 'package:moonlight_social_app/feature/splash/cubit/splash_cubit.dart';
import 'package:moonlight_social_app/shared/utils/constant/app_colors.dart';
import 'package:moonlight_social_app/shared/utils/constant/size_utils.dart';
import 'package:moonlight_social_app/widget/atom/spacer.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashCubit, SplashState>(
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
                    spaceHeight(height: SizeUtils.baseWidthHeight110),
                    Image.asset(
                      "assets/images/img_logo_splash.png",
                      width: 170,
                      height: 170,
                    ),
                    spaceHeight(height: SizeUtils.baseWidthHeight32),
                    Text(
                      "Agreement",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: 32,
                        fontWeight: FontWeight.w400,
                        color: AppColors.secondary,
                      ),
                    ),
                    spaceHeight(height: SizeUtils.baseWidthHeight16),
                    Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: SizeUtils.basePaddingMargin45),
                      child: Text(
                        "Dating apps typically wouldn't "
                        "have agreements between  users in the traditional sense."
                        "They do, however, have terms "
                        "and conditions you agree "
                        "to when using the platform. ",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.montserrat(
                          fontSize: 18,
                          fontWeight: FontWeight.w300,
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                    spaceHeight(height: SizeUtils.baseWidthHeight40),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, Routes.onboard);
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
                          "Get Started",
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
