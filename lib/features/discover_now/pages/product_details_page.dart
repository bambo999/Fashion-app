import 'package:flutter/material.dart';
import 'package:lumiere_fashion_app/core/strings/app_strings.dart';
import 'package:lumiere_fashion_app/core/theme/app_colors.dart';
import 'package:lumiere_fashion_app/features/discover_now/models/product.dart';
import 'package:lumiere_fashion_app/features/discover_now/widgets/cream_header.dart';
import 'package:lumiere_fashion_app/features/discover_now/widgets/circle_icon_button.dart';

class LumiereProductDetailsPage extends StatefulWidget {
  final Product product;
  const LumiereProductDetailsPage({super.key, required this.product});

  @override
  State<LumiereProductDetailsPage> createState() => _LumiereProductDetailsPageState();
}

class _LumiereProductDetailsPageState extends State<LumiereProductDetailsPage> {
  late int _selectedGalleryIndex;
  late String _selectedSize;

  @override
  void initState() {
    super.initState();
    _selectedGalleryIndex = 0;
    _selectedSize = widget.product.sizeOptions.contains(AppStrings.defaultSize)
        ? AppStrings.defaultSize
        : widget.product.sizeOptions.first;
  }

  @override
  Widget build(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBlack,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            CreamHeader(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleIconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: AppColors.black,
                      size: 22,
                    ),
                    onTap: () => Navigator.pop(context),
                  ),
                  Text(
                    AppStrings.product,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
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
            ),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Container(
                        height: MediaQuery.of(context).size.height * 0.48,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.cardGrey,
                          borderRadius: BorderRadius.circular(35),
                        ),
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(35),
                                child: Image.asset(
                                  widget.product.galleryImages[_selectedGalleryIndex],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 16,
                              right: 16,
                              bottom: 16,
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  return SingleChildScrollView(
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: List.generate(
                                          widget.product.galleryImages.length,
                                          (index) {
                                            final isCurrent = _selectedGalleryIndex == index;
                                            return Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                                              child: GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    _selectedGalleryIndex = index;
                                                  });
                                                },
                                                child: Container(
                                                  width: 52,
                                                  height: 52,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(12),
                                                      border: isCurrent
                                                          ? Border.all(color: AppColors.black, width: 2)
                                                          : Border.all(color: AppColors.black12, width: 1),
                                                  ),
                                                  child: ClipRRect(
                                                    borderRadius: BorderRadius.circular(10),
                                                    child: Image.asset(
                                                      widget.product.galleryImages[index],
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  );
                                }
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
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(35),
                        ),
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text(
                                      widget.product.detailsTitle,
                                      style: const TextStyle(
                                        color: AppColors.black,
                                        fontSize: 22,
                                        fontWeight: FontWeight.w600,
                                        height: 1.2,
                                      ),
                                    ),
                                ),
                                  Text(
                                    '${AppStrings.pricePrefix}${widget.product.price}',
                                    style: const TextStyle(
                                      color: AppColors.black,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              AppStrings.selectSize,
                              style: const TextStyle(
                                color: AppColors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              child: Row(
                                children: widget.product.sizeOptions.map((size) {
                                  final isSelected = _selectedSize == size;
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          _selectedSize = size;
                                        });
                                      },
                                      child: Container(
                                        width: 44,
                                        height: 44,
                                        decoration: BoxDecoration(
                                          color: isSelected ? AppColors.black : AppColors.white,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: isSelected ? AppColors.black : AppColors.borderLight,
                                            width: 1,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            size,
                                            style: TextStyle(
                                              color: isSelected ? AppColors.white : AppColors.black,
                                              fontSize: 14,
                                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              widget.product.description,
                              style: const TextStyle(
                                color: AppColors.descriptionGrey,
                                fontSize: 14,
                                height: 1.4,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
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
                width: double.infinity,
                height: 75,
                decoration: BoxDecoration(
                  color: AppColors.creamButton,
                  borderRadius: BorderRadius.circular(35),
                ),
                child: Center(
                  child: Text(
                    AppStrings.addToCart,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
