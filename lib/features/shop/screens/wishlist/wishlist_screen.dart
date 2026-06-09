import 'package:e_store_app/common/styles/shimmer_effect.dart';
import 'package:e_store_app/common/widgets/Appbar/custom_appbar.dart';
import 'package:e_store_app/common/widgets/icons/circular_icon.dart';
import 'package:e_store_app/common/widgets/layouts/grid_layout_custom.dart';
import 'package:e_store_app/common/widgets/products/product_and_brands/product_card_vert.dart';
import 'package:e_store_app/features/shop/controllers/favourite_controller.dart';
import 'package:e_store_app/features/shop/screens/home/home_screen.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:e_store_app/utils/helpers/cloud_helper.dart';
import 'package:e_store_app/utils/helpers/e_helper_func.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = EHelperFunc.isDarkMode(context);
    final controller = FavouriteController.instance;
    return Scaffold(
      appBar: CustomAppbar(
        title:
            Text("Wishlist", style: Theme.of(context).textTheme.headlineMedium),
        actions: [
          CircularIcon(
            isDark: isDark,
            icon: Iconsax.add,
            onPressed: () => Get.to(() => HomeScreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
          child: Padding(
              padding: EdgeInsets.all(SizesLW.defaultSpaces),
              child: Obx(
                () => FutureBuilder(
                    future: controller.favoriteProducts(),
                    builder: (context, snapshot) {
                      const loader = ShimmerEffect();
                      final widget = CloudHelper.checkingMultipleRecordState(
                          snapshot: snapshot, loader: loader);
                      if (widget != null) return widget;
                      final products = snapshot.data!;
                      return GridLayoutCustom(
                          itemCount: products.length,
                          itemBuilder: (context, index) =>
                              ProductCardVert(product: products[index]));
                    }),
              ))),
    );
  }
}
