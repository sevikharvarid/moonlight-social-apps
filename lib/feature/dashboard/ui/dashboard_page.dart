import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moonlight_social_app/feature/dashboard/cubit/dashboard_cubit.dart';
import 'package:moonlight_social_app/feature/dashboard/cubit/dashboard_state.dart';
import 'package:moonlight_social_app/feature/home_page/cubit/home_cubit.dart';
import 'package:moonlight_social_app/feature/home_page/ui/home_page.dart';
import 'package:moonlight_social_app/shared/utils/constant/app_colors.dart';
import 'package:moonlight_social_app/widget/appbar/fab_bottom_appbar.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({
    super.key,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DashboardCubit>();
    return Scaffold(
      body: BlocConsumer<DashboardCubit, DashboardState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is DashboardHome) {
            return BlocProvider<HomeCubit>(
              create: (context) => HomeCubit()..initCubit(),
              child: const HomePage(),
            );
          }

          return Scaffold(
            body: Container(),
          );
        },
      ),
      bottomNavigationBar: FABBottomAppBar(
        backgroundColor: AppColors.grey200,
        notchedShape: const CircularNotchedRectangle(),
        selectedColor: AppColors.primary,
        color: Colors.grey,
        onTabSelected: (i) {
          cubit.changePage(i);
        },
        items: [
          FABBottomAppBarItem(
              iconData: Icons.home, text: "assets/images/img_menu_love.png"),
          FABBottomAppBarItem(
              iconData: Icons.chat, text: "assets/images/img_menu_chat.png"),
          FABBottomAppBarItem(
              iconData: Icons.menu, text: "assets/images/img_menu_center.png"),
          FABBottomAppBarItem(
              iconData: Icons.location_on,
              text: "assets/images/img_menu_location.png"),
          FABBottomAppBarItem(
              iconData: Icons.person,
              text: "assets/images/img_menu_profile.png"),
        ],
      ),
    );
  }
}
