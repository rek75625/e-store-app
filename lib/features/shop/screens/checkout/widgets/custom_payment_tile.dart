import 'package:e_store_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:e_store_app/features/shop/controllers/checkout_controller.dart';
import 'package:e_store_app/features/shop/models/payment_method_model.dart';
import 'package:e_store_app/utils/contants/colors.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:e_store_app/utils/helpers/e_helper_func.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CustomPaymentTile extends StatelessWidget {
  final PaymentMethodModel paymentMethod;
  const CustomPaymentTile({super.key, required this.paymentMethod});

  @override
  Widget build(BuildContext context) {
    final controller = CheckOutController.instance;
    return ListTile(
      contentPadding: EdgeInsets.all(0),
      onTap: () {
        controller.selectPayMethod.value = paymentMethod;
        Get.back();
      },
      leading: CircularContainer(
        width: 60,
        height: 40,
        backgroundColor: EHelperFunc.isDarkMode(context)
            ? EStoreColors.light
            : EStoreColors.white,
        padding: EdgeInsets.all(SizesLW.sm),
        child:
            Image(image: AssetImage(paymentMethod.image), fit: BoxFit.contain),
      ),
      title: Text(paymentMethod.name),
      trailing: Icon(Iconsax.arrow_right_34),
    );
  }
}
