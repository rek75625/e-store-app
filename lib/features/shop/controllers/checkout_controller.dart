import 'package:e_store_app/common/widgets/texts/section_heading.dart';
import 'package:e_store_app/features/shop/models/payment_method_model.dart';
import 'package:e_store_app/features/shop/screens/checkout/widgets/custom_payment_tile.dart';
import 'package:e_store_app/utils/contants/image_strings.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckOutController extends GetxController {
  static CheckOutController get instance => Get.find();

  final Rx<PaymentMethodModel> selectPayMethod = PaymentMethodModel.empty().obs;

  @override
  void onInit() {
    selectPayMethod.value =
        PaymentMethodModel(name: "Paypal", image: ImageStrings.paypal);
    super.onInit();
  }

  /// selection of payment method
  Future<dynamic> selectionPaymentMethod(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (context) => SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(SizesLW.lg),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeading(
                          title: "Select Payment Method",
                          showActionButton: false),
                      SizedBox(height: SizesLW.spacesBtwSections),
                      CustomPaymentTile(
                          paymentMethod: PaymentMethodModel(
                              name: "Paypal", image: ImageStrings.paypal)),
                      SizedBox(height: SizesLW.spaceBtwItems / 2),
                      CustomPaymentTile(
                          paymentMethod: PaymentMethodModel(
                              name: "Google Pay",
                              image: ImageStrings.googlepay)),
                      SizedBox(height: SizesLW.spaceBtwItems / 2),
                      CustomPaymentTile(
                          paymentMethod: PaymentMethodModel(
                              name: "Apple Pay", image: ImageStrings.applepay)),
                      SizedBox(height: SizesLW.spaceBtwItems / 2),
                      CustomPaymentTile(
                          paymentMethod: PaymentMethodModel(
                              name: "VISA", image: ImageStrings.visa)),
                      SizedBox(height: SizesLW.spaceBtwItems / 2),
                      CustomPaymentTile(
                          paymentMethod: PaymentMethodModel(
                              name: "Master Card",
                              image: ImageStrings.mastercard)),
                      SizedBox(height: SizesLW.spaceBtwItems / 2),
                      CustomPaymentTile(
                          paymentMethod: PaymentMethodModel(
                              name: "Paytm", image: ImageStrings.paytm)),
                      SizedBox(height: SizesLW.spaceBtwItems / 2),
                      CustomPaymentTile(
                          paymentMethod: PaymentMethodModel(
                              name: "Paystack", image: ImageStrings.paystack)),
                      SizedBox(height: SizesLW.spaceBtwItems / 2),
                      CustomPaymentTile(
                          paymentMethod: PaymentMethodModel(
                              name: "Credit Card",
                              image: ImageStrings.creditcard)),
                      SizedBox(height: SizesLW.spaceBtwItems / 2),
                      SizedBox(height: SizesLW.spacesBtwSections),
                    ]),
              ),
            ));
  }
}
