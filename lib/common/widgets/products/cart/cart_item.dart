import 'package:e_store_app/common/widgets/image/circular_image.dart';
import 'package:e_store_app/common/widgets/texts/brandtitle_verifyicon.dart';
import 'package:e_store_app/common/widgets/texts/product_title.dart';
import 'package:e_store_app/features/shop/models/cart_item_model.dart';
import 'package:e_store_app/utils/contants/colors.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:e_store_app/utils/helpers/e_helper_func.dart';
import 'package:flutter/material.dart';

class CustomItemCart extends StatelessWidget {
  final CartItemModel item;
  const CustomItemCart({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircularImage(
            image: item.image ?? '',
            width: 60,
            height: 60,
            isNetworkImage: true,
            backgroundColor: EHelperFunc.isDarkMode(context)
                ? EStoreColors.darkerGrey
                : EStoreColors.light),
        SizedBox(width: SizesLW.spaceBtwItems),

        /// Title, Price and size
        Expanded(
            child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BrandtitleVerifyicon(title: item.brandName ?? ""),
            Flexible(child: ProductTitle(title: item.title, maxLines: 1)),

            /// Attribute
            Text.rich(TextSpan(
                children: (item.selectedVariation ?? {})
                    .entries
                    .map((e) => TextSpan(children: [
                          TextSpan(
                              text: e.key,
                              style: Theme.of(context).textTheme.bodySmall),
                          TextSpan(
                              text: e.value,
                              style: Theme.of(context).textTheme.bodyLarge),
                        ]))
                    .toList()))
          ],
        )),
      ],
    );
  }
}
