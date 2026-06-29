import 'package:flutter/material.dart';
import 'package:lumiere_fashion_app/core/routes/app_router.dart';
import 'package:lumiere_fashion_app/core/strings/app_strings.dart';
import 'package:lumiere_fashion_app/core/theme/app_colors.dart';
import 'package:lumiere_fashion_app/app_data/product_data.dart';
import 'package:lumiere_fashion_app/features/discover_now/widgets/product_card.dart';
import 'package:lumiere_fashion_app/features/discover_now/widgets/nav_bar_icons.dart';
import 'package:lumiere_fashion_app/features/discover_now/widgets/custom_menu_icon.dart';
import 'package:lumiere_fashion_app/features/discover_now/widgets/cream_header.dart';
import 'package:lumiere_fashion_app/features/discover_now/widgets/circle_icon_button.dart';

class LumiereDiscoveryPage extends StatefulWidget {
  const LumiereDiscoveryPage({super.key});

  @override
  State<LumiereDiscoveryPage> createState() => _LumiereDiscoveryPageState();
}

class _LumiereDiscoveryPageState extends State<LumiereDiscoveryPage> {
  int _selectedCategoryIndex = 0;
  int _selectedNavIndex = 0;
  final FocusNode _searchFocusNode = FocusNode();

  final List<String> _categories = [
    AppStrings.categoryTrending,
    AppStrings.categoryShoes,
    AppStrings.categorySweatshirts,
    AppStrings.categoryShirts,
    AppStrings.categoryBags,
  ];

  @override
  void dispose() {
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBlack,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              CreamHeader(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleIconButton(
                        icon: const CustomMenuIcon(),
                        onTap: () {},
                      ),
                      Text(
                        AppStrings.lumiere,
                        style: const TextStyle(
                          fontFamily: 'serif',
                          color: AppColors.black,
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      CircleIconButton(
                        icon: const Icon(
                          Icons.shopping_bag_outlined,
                          color: AppColors.black,
                          size: 22,
                        ),
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.creamInput,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.search,
                          color: AppColors.black54,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            focusNode: _searchFocusNode,
                            style: const TextStyle(
                              color: AppColors.black,
                              fontSize: 16,
                            ),
                            decoration: InputDecoration(
                              hintText: AppStrings.searchHint,
                              hintStyle: const TextStyle(
                                color: AppColors.black45,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.all(Radius.circular(40)),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(40)),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(top: 24, bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 44,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            itemCount: _categories.length,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemBuilder: (context, index) {
                              final isSelected = _selectedCategoryIndex == index;
                              return Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: GestureDetector(
                                  onTap: () {
                                    _searchFocusNode.unfocus();
                                    FocusScope.of(context).unfocus();
                                    setState(() {
                                      _selectedCategoryIndex = index;
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: isSelected ? AppColors.black : AppColors.white,
                                      borderRadius: BorderRadius.circular(22),
                                      border: Border.all(
                                        color: isSelected ? AppColors.black : AppColors.borderLight,
                                        width: 1,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _categories[index],
                                        style: TextStyle(
                                          color: isSelected ? AppColors.white : AppColors.black,
                                          fontSize: 15,
                                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 20,
                              childAspectRatio: 0.65,
                            ),
                            itemCount: productCatalog.length,
                            itemBuilder: (context, index) {
                              final product = productCatalog[index];
                              return ProductCard(
                                product: product,
                                onFavoriteToggle: () {
                                  setState(() {
                                    product.isFavorite = !product.isFavorite;
                                  });
                                },
                                onTap: () {
                                  _searchFocusNode.unfocus();
                                  FocusScope.of(context).unfocus();
                                  Navigator.pushNamed(context, RoutePaths.productDetails, arguments: product);
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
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
              child: Container(
                height: 75,
                decoration: BoxDecoration(
                  color: AppColors.creamButton,
                  borderRadius: BorderRadius.circular(35),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildNavItem(0, CustomHomeIcon(isSelected: _selectedNavIndex == 0)),
                    _buildNavItem(1, CustomHeartIcon(isSelected: _selectedNavIndex == 1)),
                    _buildNavItem(2, CustomSettingsIcon(isSelected: _selectedNavIndex == 2)),
                    _buildNavItem(3, CustomProfileIcon(isSelected: _selectedNavIndex == 3)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

  Widget _buildNavItem(int index, Widget icon) {
    return GestureDetector(
      onTap: () {
        _searchFocusNode.unfocus();
        FocusScope.of(context).unfocus();
        setState(() {
          _selectedNavIndex = index;
        });
      },
      child: Container(
        width: 50,
        height: 50,
        color: AppColors.transparent,
        child: Center(
          child: icon,
        ),
      ),
    );
  }
}
