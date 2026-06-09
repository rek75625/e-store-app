import 'package:e_store_app/common/widgets/Appbar/custom_appbar.dart';
import 'package:e_store_app/features/shop/controllers/cart_controller.dart';
import 'package:e_store_app/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:e_store_app/features/shop/screens/checkout/checkout.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:e_store_app/utils/contants/text_strings.dart';
import 'package:e_store_app/utils/helpers/e_helper_func.dart';
import 'package:e_store_app/utils/logging/custom_animation_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = EHelperFunc.isDarkMode(context);
    final controller = CartController.instance;
    return Scaffold(
      appBar: CustomAppbar(
          showBackArrow: true,
          title:
              Text("Cart", style: Theme.of(context).textTheme.headlineSmall)),
      body: Obx(() {
        final emptyWidget = CustomAnimateLoader(
          text: "Whoops! Cart is Empty",
          animation: TextStrings.submit,
          showAction: true,
          actionText: 'Let\'s fill it',
        );

        if (controller.cartItemModelList.isEmpty) {
          return emptyWidget;
        } else {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(SizesLW.defaultSpaces),
              child: CartItems(isDark: isDark),
            ),
          );
        }
      }),
      bottomNavigationBar: controller.cartItemModelList.isEmpty
          ? SizedBox()
          : Padding(
              padding: const EdgeInsets.all(SizesLW.defaultSpaces),
              child: ElevatedButton(
                  onPressed: () => Get.to(() => CheckoutScreen()),
                  child: Obx(() =>
                      Text("CheckOut \$${controller.totalCartPrice.value}"))),
            ),
    );
  }
}
