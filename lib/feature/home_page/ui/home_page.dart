import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_social_app/feature/home_page/cubit/home_cubit.dart';
import 'package:moonlight_social_app/feature/home_page/cubit/home_state.dart';
import 'package:moonlight_social_app/shared/utils/constant/app_colors.dart';
import 'package:moonlight_social_app/shared/utils/constant/size_utils.dart';
import 'package:moonlight_social_app/widget/atom/spacer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.background,
            elevation: 0,
            leading: GestureDetector(
              onTap: () {},
              child: Image.asset(
                "assets/images/img_menu.png",
                scale: 5,
              ),
            ),
            centerTitle: true,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/img_app.png",
                  scale: 5,
                ),
                spaceWidth(width: SizeUtils.basePaddingMargin8),
                Text(
                  "Moonlight",
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
            actions: [
              Image.asset(
                "assets/images/img_profile_example.png",
                scale: 4,
              )
            ],
          ),
          body: Container(
            color: AppColors.background,
            child: Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 1.3,
                height: MediaQuery.of(context).size.height / 1.5,
                child: Transform.rotate(
                  angle: 3.14,
                  alignment: Alignment.center,
                  child: AppinioSwiper(
                      backgroundCardCount: 2,
                      cardBuilder: (context, index) {
                        return Transform.rotate(
                          angle: 3.14,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              'assets/images/img_example.png',
                              scale: 2,
                              fit: BoxFit.fill,
                            ),
                          ),
                        );
                      },
                      cardCount: 4),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class SwipeCardsScreen extends StatefulWidget {
  const SwipeCardsScreen({super.key});

  @override
  _SwipeCardsScreenState createState() => _SwipeCardsScreenState();
}

class _SwipeCardsScreenState extends State<SwipeCardsScreen> {
  List<String> cardList = [
    'Card 1',
    'Card 2',
    'Card 3',
    'Card 4',
    'Card 5',
  ];

  void removeCard() {
    setState(() {
      cardList.removeAt(0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Swipe Cards'),
      ),
      body: Center(
        child: cardList.isEmpty
            ? const Text('No more cards')
            : Stack(
                children: cardList.reversed.map((card) {
                  return Draggable(
                    onDragEnd: (drag) {
                      removeCard();
                    },
                    feedback: Card(
                      elevation: 8,
                      child: SizedBox(
                        width: 300,
                        height: 200,
                        child: Center(
                          child: Text(card),
                        ),
                      ),
                    ),
                    childWhenDragging: Container(),
                    child: Card(
                      elevation: 4,
                      child: SizedBox(
                        width: 300,
                        height: 200,
                        child: Center(
                          child: Text(card),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
      ),
    );
  }
}
