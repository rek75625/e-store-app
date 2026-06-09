import 'package:e_store_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:e_store_app/common/widgets/texts/section_heading.dart';
import 'package:e_store_app/features/shop/controllers/checkout_controller.dart';
import 'package:e_store_app/utils/contants/colors.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:e_store_app/utils/helpers/e_helper_func.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BillingPaymentSection extends StatelessWidget {
  const BillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = EHelperFunc.isDarkMode(context);
    final checkOutController = Get.put(CheckOutController());
    return Column(
      children: [
        SectionHeading(
            title: "Payment Method",
            buttonTitle: "Change",
            onPressed: () =>
                checkOutController.selectionPaymentMethod(context)),
        SizedBox(height: SizesLW.spaceBtwItems / 2),
        Obx(
          () => Row(
            children: [
              CircularContainer(
                width: 60,
                height: 35,
                backgroundColor:
                    isDark ? EStoreColors.dark : EStoreColors.white,
                padding: EdgeInsets.all(SizesLW.sm),
                child: Image(
                    image: AssetImage(
                        checkOutController.selectPayMethod.value.image),
                    fit: BoxFit.contain),
              ),
              SizedBox(height: SizesLW.spaceBtwItems / 2),
              Text(checkOutController.selectPayMethod.value.name,
                  style: Theme.of(context).textTheme.bodyLarge)
            ],
          ),
        ),
      ],
    );
  }
}
