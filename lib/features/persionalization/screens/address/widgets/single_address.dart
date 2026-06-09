import 'package:e_store_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:e_store_app/features/persionalization/controllers/address_controller.dart';
import 'package:e_store_app/features/shop/models/address_model.dart';
import 'package:e_store_app/utils/contants/colors.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:e_store_app/utils/helpers/e_helper_func.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SingleAddress extends StatelessWidget {
  final AddressModel addressModel;
  final VoidCallback onTap;
  const SingleAddress({
    super.key,
    required this.addressModel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;
    final isDark = EHelperFunc.isDarkMode(context);

    return Obx(
      () {
        final selectedAddressId = controller.selectedAddress.value.id;
        final selectedAddress = selectedAddressId == addressModel.id;
        return InkWell(
          onTap: onTap,
          child: CircularContainer(
            padding: EdgeInsets.all(SizesLW.md),
            width: double.infinity,
            showBorder: true,
            backgroundColor: selectedAddress
                ? EStoreColors.primary.withValues(alpha: 0.5)
                : Colors.transparent,
            borderColor: selectedAddress
                ? Colors.transparent
                : isDark
                    ? EStoreColors.darkerGrey
                    : EStoreColors.grey,
            margin: EdgeInsets.only(bottom: SizesLW.spaceBtwItems),
            child: Stack(
              children: [
                Positioned(
                  right: 5,
                  top: 0,
                  child: Icon(selectedAddress ? Iconsax.tick_circle5 : null,
                      color: selectedAddress
                          ? isDark
                              ? EStoreColors.light
                              : EStoreColors.dark.withValues(alpha: 0.6)
                          : null),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(addressModel.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleLarge),
                    SizedBox(height: SizesLW.sm / 2),
                    Text(addressModel.postalCode.toString(),
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    SizedBox(height: SizesLW.sm / 2),
                    Text(addressModel.street.toString(), softWrap: true)
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
