import 'package:e_store_app/features/shop/controllers/cart_controller.dart';
import 'package:e_store_app/features/shop/screens/cart/cart_screen.dart';
import 'package:e_store_app/utils/contants/colors.dart';
import 'package:e_store_app/utils/helpers/e_helper_func.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CartCounterIcon extends StatelessWidget {
  final Color? iconColor, counterBgColor, counterTextColor;
  const CartCounterIcon(
      {super.key, this.iconColor, this.counterBgColor, this.counterTextColor});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunc.isDarkMode(context);
    final controller = Get.put(CartController());
    return Stack(
      children: [
        IconButton(
            onPressed: () => Get.to(() => CartScreen()),
            icon: Icon(Iconsax.shopping_bag, color: iconColor)),
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
                color: counterBgColor ??
                    (dark ? EStoreColors.white : EStoreColors.black),
                borderRadius: BorderRadius.circular(100)),
            child: Center(
              child: Obx(
                () => Text(controller.noOfCartItems.value.toString(),
                    style: Theme.of(context).textTheme.labelLarge!.apply(
                        color: counterBgColor ??
                            (dark ? EStoreColors.white : EStoreColors.black),
                        fontSizeFactor: 0.8)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
