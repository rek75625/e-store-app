import 'package:e_store_app/common/widgets/icons/circular_icon.dart';
import 'package:e_store_app/features/shop/controllers/favourite_controller.dart';
import 'package:e_store_app/utils/contants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FavouriteIcon extends StatelessWidget {
  final bool isDark;
  final String productId;
  const FavouriteIcon(
      {super.key, required this.isDark, required this.productId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavouriteController());
    return Obx(
      () => CircularIcon(
          isDark: isDark,
          icon:
              controller.isFavorite(productId) ? Iconsax.heart5 : Iconsax.heart,
          color: controller.isFavorite(productId)
              ? EStoreColors.error
              : EStoreColors.white,
          onPressed: () => controller.toggleFavortieProduct(productId)),
    );
  }
}
