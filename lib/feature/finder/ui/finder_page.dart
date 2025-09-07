import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_social_app/config/routes.dart';
import 'package:moonlight_social_app/feature/finder/cubit/finder_cubit.dart';
import 'package:moonlight_social_app/feature/finder/cubit/finder_state.dart';
import 'package:moonlight_social_app/shared/utils/constant/app_colors.dart';
import 'package:moonlight_social_app/shared/utils/constant/size_utils.dart';
import 'package:moonlight_social_app/widget/atom/spacer.dart';

class FinderPage extends StatefulWidget {
  const FinderPage({super.key});

  @override
  State<FinderPage> createState() => _FinderPageState();
}

class _FinderPageState extends State<FinderPage> {
  TextEditingController firstName = TextEditingController();
  TextEditingController lastName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FinderCubit, FinderState>(
      listener: (context, state) {},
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
                    spaceHeight(height: SizeUtils.baseWidthHeight100),
                    Text(
                      "Find your",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "perfect",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.montserrat(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: AppColors.secondary,
                          ),
                        ),
                        spaceWidth(width: SizeUtils.basePaddingMargin10),
                        Text(
                          "partner",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.montserrat(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    spaceHeight(height: SizeUtils.basePaddingMargin34),
                    Image.asset(
                      "assets/images/img_nearby_partner.png",
                      width: 300,
                      height: 300,
                    ),
                    spaceHeight(height: SizeUtils.basePaddingMargin34),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, Routes.dashboard);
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
                          "Continue",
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
