import 'package:flutter/material.dart';
import 'package:lumiere_fashion_app/core/routes/app_router.dart';
import 'package:lumiere_fashion_app/core/strings/app_strings.dart';
import 'package:lumiere_fashion_app/core/theme/app_colors.dart';
import 'package:lumiere_fashion_app/features/discover_now/widgets/marquee_text.dart';

class LumiereWelcomePage extends StatelessWidget {
  const LumiereWelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBlack,
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
                image: DecorationImage(
                  image: AssetImage('assets/images/model_jacket.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: MediaQuery.of(context).padding.top + 16,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        AppStrings.lumiere,
                        style: const TextStyle(
                          fontFamily: 'serif',
                          color: AppColors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: -20,
                    right: -20,
                    child: Opacity(
                      opacity: 0.15,
                      child: Center(
                        child: Text(
                          AppStrings.lumiere,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.visible,
                          style: const TextStyle(
                            fontFamily: 'serif',
                            color: AppColors.white,
                            fontSize: 100,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 4.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              height: 90,
              decoration: BoxDecoration(
                color: AppColors.creamButton,
                borderRadius: BorderRadius.circular(35),
              ),
              alignment: Alignment.center,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(35),
                child: const MarqueeText(
                  text: AppStrings.trendingCollection,
                  speed: 70.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              bottom: bottomPadding > 0 ? bottomPadding : 16.0,
            ),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, RoutePaths.discovery);
              },
              child: Container(
                width: double.infinity,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.caramel,
                  borderRadius: BorderRadius.circular(35),
                ),
                child: Center(
                  child: Text(
                    AppStrings.discoverNow,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
