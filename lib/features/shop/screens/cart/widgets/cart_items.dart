import 'package:e_store_app/common/widgets/products/cart/addremove_btn.dart';
import 'package:e_store_app/common/widgets/products/cart/cart_item.dart';
import 'package:e_store_app/common/widgets/products/cart/product_price_text.dart';
import 'package:e_store_app/features/shop/controllers/cart_controller.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartItems extends StatelessWidget {
  const CartItems(
      {super.key, required this.isDark, this.showAddRemoveButton = true});

  final bool isDark;
  final bool showAddRemoveButton;

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    return Obx(
      () => ListView.separated(
          shrinkWrap: true,
          itemBuilder: (context, index) => Obx(() {
                final item = cartController.cartItemModelList[index];
                return Column(
                  children: [
                    CustomItemCart(item: item),
                    if (showAddRemoveButton)
                      SizedBox(height: SizesLW.spaceBtwItems),
                    if (showAddRemoveButton)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(width: 70),
                              ProductQuatityWithAddAndRemove(
                                  isDark: isDark,
                                  quantity: item.quantity,
                                  add: () =>
                                      cartController.addOneItemToCart(item),
                                  remove: () =>
                                      cartController.removeOneItemToCart(item))
                            ],
                          ),
                          ProductPriceText(
                              price: (item.price * item.quantity)
                                  .toStringAsFixed(1))
                        ],
                      ),
                  ],
                );
              }),
          separatorBuilder: (context, index) =>
              SizedBox(height: SizesLW.spacesBtwSections),
          itemCount: cartController.cartItemModelList.length),
    );
  }
}
